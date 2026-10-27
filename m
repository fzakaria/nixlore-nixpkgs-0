From: "Jorrit van der Heide" <jorrit+git@bw20.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/filebrowser: harden systemd unit
Date: Tue, 27 Oct 2026 08:35:29 +0000
Message-ID: <579583.patch.89df5a38cef0@nixpkgs.nixlore.dev>
In-Reply-To: <579583@nixpkgs.nixlore.dev>
References: <579583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579583/commits/89df5a38cef0ed47bc5b18f11deb60baecd36ee2
X-GitHub-Login: jorritvanderheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The unit left the whole system writable and had no syscall filter. It
only writes to settings.root and its database's directory, so mount
the rest read-only (ProtectSystem = strict) and bind those two.

ProtectHome = true would break a root under /home: /home becomes
inaccessible, and a non-root user can't get through it to a writable
path below. ProtectHome = "tmpfs" with BindPaths keeps such a root
reachable through an empty /home, which hides every other home
directory.

The rest is the usual set: no capabilities, private /tmp, other
processes invisible, @system-service syscalls minus @privileged and
@resources. systemd-analyze security --offline: 6.0 MEDIUM before,
1.3 OK after.

The VM test now logs in and uploads a file, with the default root and
one under /home, and checks no other home directory is visible.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../manual/release-notes/rl-2611.section.md   | 13 ++++
 .../modules/services/web-apps/filebrowser.nix | 25 +++++++
 nixos/tests/filebrowser.nix                   | 65 ++++++++++++++-----
 3 files changed, 88 insertions(+), 15 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 4f64702bfee1..f3e526d898e5 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -394,6 +394,19 @@
 
 - The [bazarr](#opt-services.bazarr.enable) systemd service has been security hardened. If you are storing/accessing data in `/home`, you will need to adjust the `ProtectHome` option.
 
+- The [filebrowser](#opt-services.filebrowser.enable) service now runs in a stricter sandbox.
+  It writes only to [`settings.root`](#opt-services.filebrowser.settings.root) and the database's directory.
+  Under `/home`, `/root` and `/run/user`, it sees `settings.root` and nothing else.
+  Give it write access to other paths, such as the targets of symlinks in `settings.root`:
+
+  ```nix
+  {
+    systemd.services.filebrowser.serviceConfig.BindPaths = [ "/srv/media" ];
+  }
+  ```
+
+  For read-only access to a path under `/home`, use `BindReadOnlyPaths` instead.
+
 - For security reasons, wrapped programs in `security.wrappers` are now required to be ELF executables.
 
 - `security.polkit.enablePkexecWrapper` has been introduced, making the `pkexec` setuid wrapper opt-in.
diff --git a/nixos/modules/services/web-apps/filebrowser.nix b/nixos/modules/services/web-apps/filebrowser.nix
index 0d0ce139cb10..70651bb5def3 100644
--- a/nixos/modules/services/web-apps/filebrowser.nix
+++ b/nixos/modules/services/web-apps/filebrowser.nix
@@ -112,13 +112,32 @@ in
           Group = cfg.group;
           UMask = "0077";
 
+          # FileBrowser writes only to the files it serves, its database, and
+          # its state and cache directories. BindPaths, unlike ReadWritePaths,
+          # keeps a root under /home reachable through the empty /home of
+          # ProtectHome = "tmpfs".
+          ProtectSystem = "strict";
+          BindPaths = [
+            cfg.settings.root
+            (dirOf cfg.settings.database)
+          ];
+
+          CapabilityBoundingSet = "";
           NoNewPrivileges = true;
           PrivateDevices = true;
+          PrivateTmp = true;
+          ProtectClock = true;
+          ProtectHome = "tmpfs";
+          ProtectHostname = true;
+          ProtectKernelLogs = true;
           ProtectKernelTunables = true;
           ProtectKernelModules = true;
           ProtectControlGroups = true;
+          ProtectProc = "invisible";
+          ProcSubset = "pid";
           MemoryDenyWriteExecute = true;
           LockPersonality = true;
+          RemoveIPC = true;
           RestrictAddressFamilies = [
             "AF_UNIX"
             "AF_INET"
@@ -128,6 +147,12 @@ in
           RestrictNamespaces = true;
           RestrictRealtime = true;
           RestrictSUIDSGID = true;
+          SystemCallArchitectures = "native";
+          SystemCallFilter = [
+            "@system-service"
+            "~@privileged"
+            "~@resources"
+          ];
         };
       };
 
diff --git a/nixos/tests/filebrowser.nix b/nixos/tests/filebrowser.nix
index 52999487c905..cb093823dae1 100644
--- a/nixos/tests/filebrowser.nix
+++ b/nixos/tests/filebrowser.nix
@@ -1,27 +1,62 @@
-{
-  name = "filebrowser";
+{ lib, ... }:
+let
+  node =
+    root:
+    { pkgs, ... }:
+    {
+      environment.systemPackages = [ pkgs.filebrowser ];
 
-  nodes.machine = {
-    services.filebrowser = {
-      enable = true;
-      settings = {
-        address = "localhost";
-        port = 8080;
-        database = "/var/lib/filebrowser/filebrowser.db";
+      services.filebrowser = {
+        enable = true;
+        settings = {
+          address = "localhost";
+          port = 8080;
+          database = "/var/lib/filebrowser/filebrowser.db";
+        }
+        // lib.optionalAttrs (root != null) { inherit root; };
       };
     };
+in
+{
+  name = "filebrowser";
+
+  nodes = {
+    machine = node null;
+    # A root under /home, behind ProtectHome = "tmpfs".
+    home = node "/home/shared/files";
   };
 
   testScript = ''
-    machine.start()
+    def upload_and_read_back(machine, root):
+      machine.wait_for_unit("filebrowser.service")
+      machine.wait_for_open_port(8080)
+      machine.succeed("curl --fail http://localhost:8080/")
+      machine.succeed("stat /var/lib/filebrowser/filebrowser.db")
+
+      machine.systemctl("stop filebrowser.service")
+      machine.succeed("runuser -u filebrowser -- filebrowser -d /var/lib/filebrowser/filebrowser.db users add tester testpassword1234 --perm.admin")
+      machine.systemctl("start filebrowser.service")
+      machine.wait_for_open_port(8080)
+
+      token = machine.succeed("""curl --fail --json '{"username": "tester", "password": "testpassword1234"}' http://localhost:8080/api/login""").strip()
+      auth = f"--header 'X-Auth: {token}'"
+      machine.succeed(f"curl --fail {auth} --data-binary 'hello' -X POST 'http://localhost:8080/api/resources/upload.txt?override=true'")
+      assert machine.succeed(f"curl --fail {auth} http://localhost:8080/api/raw/upload.txt") == "hello"
+      machine.succeed(f"grep -qx hello {root}/upload.txt")
 
-    machine.wait_for_unit("filebrowser.service")
-    machine.wait_for_open_port(8080)
+    start_all()
 
-    machine.succeed("curl --fail http://localhost:8080/")
+    with subtest("FileBrowser serves its default root"):
+      upload_and_read_back(machine, "/var/lib/filebrowser/data")
 
-    machine.succeed("stat /var/lib/filebrowser/filebrowser.db")
+    with subtest("FileBrowser serves a root under /home"):
+      upload_and_read_back(home, "/home/shared/files")
 
-    machine.shutdown()
+    with subtest("Other home directories stay hidden"):
+      home.succeed("install -d -m 0755 /home/alice && echo secret > /home/alice/secret.txt")
+      home.systemctl("restart filebrowser.service")
+      home.wait_for_open_port(8080)
+      pid = home.succeed("systemctl show --property MainPID --value filebrowser.service").strip()
+      assert home.succeed(f"nsenter --target {pid} --mount ls -A /home").split() == ["shared"]
   '';
 }
