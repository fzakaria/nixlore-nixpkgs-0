From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/rsnapshot: init
Date: Mon, 14 Sep 2026 04:57:51 +0000
Message-ID: <563092.patch.6d2872b6a48a@nixpkgs.nixlore.dev>
In-Reply-To: <563092@nixpkgs.nixlore.dev>
References: <563092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563092/commits/6d2872b6a48a5f6e58a8d2a102982586ded1b8dc
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix             |   1 +
 nixos/tests/rsnapshot.nix             | 105 ++++++++++++++++++++++++++
 pkgs/by-name/rs/rsnapshot/package.nix |   2 +
 3 files changed, 108 insertions(+)
 create mode 100644 nixos/tests/rsnapshot.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index f62042715f11..d36bfd30b8ff 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1633,6 +1633,7 @@ in
   routinator = handleTest ./routinator.nix { };
   rqbit = runTest ./rqbit.nix;
   rshim = handleTest ./rshim.nix { };
+  rsnapshot = runTest ./rsnapshot.nix;
   rspamd = handleTest ./rspamd.nix { };
   rspamd-trainer = runTest ./rspamd-trainer.nix;
   rss-bridge = handleTest ./web-apps/rss-bridge { };
diff --git a/nixos/tests/rsnapshot.nix b/nixos/tests/rsnapshot.nix
new file mode 100644
index 000000000000..70211f2ac0b1
--- /dev/null
+++ b/nixos/tests/rsnapshot.nix
@@ -0,0 +1,105 @@
+{ pkgs, lib, ... }:
+
+let
+  inherit (import ./ssh-keys.nix pkgs)
+    snakeOilPrivateKey
+    snakeOilPublicKey
+    snakeOilEd25519PrivateKey
+    snakeOilEd25519PublicKey
+    ;
+
+  localDir = "/data/local";
+  localFile = "keep.txt";
+  localFileData = "This file should be backed up locally.";
+
+  remoteDir = "/data/remote";
+  remoteFile = "keep.txt";
+  remoteFileData = "This file should be backed up over ssh.";
+
+  snapshotRoot = "/var/cache/rsnapshot";
+in
+{
+  name = "rsnapshot";
+  meta.maintainers = [ lib.maintainers.h7x4 ];
+
+  containers.backup = {
+    systemd.tmpfiles.settings."10-rsnapshot-test" = {
+      ${localDir}.d.mode = "0700";
+      "${localDir}/${localFile}".f = {
+        mode = "0644";
+        argument = localFileData;
+      };
+      ${snapshotRoot}.d.mode = "0700";
+    };
+
+    programs.ssh = {
+      systemd-ssh-proxy.enable = false;
+      knownHosts.server = {
+        hostNames = [ "server" ];
+        publicKey = snakeOilPublicKey;
+      };
+      extraConfig = ''
+        Host server
+          IdentityFile ${snakeOilEd25519PrivateKey}
+      '';
+    };
+
+    services.rsnapshot = {
+      enable = true;
+      extraConfig = ''
+        snapshot_root	${snapshotRoot}/
+        retain	daily	6
+        backup	${localDir}/	localhost/
+        backup	root@server:${remoteDir}/	server/
+      '';
+    };
+  };
+
+  containers.server = {
+    systemd.tmpfiles.settings."10-rsnapshot-test" = {
+      ${remoteDir}.d.mode = "0700";
+      "${remoteDir}/${remoteFile}".f = {
+        mode = "0644";
+        argument = remoteFileData;
+      };
+    };
+
+    services.openssh = {
+      enable = true;
+      hostKeys = [
+        {
+          type = "ecdsa";
+          path = "${snakeOilPrivateKey}";
+        }
+      ];
+    };
+
+    users.users.root.openssh.authorizedKeys.keys = [ snakeOilEd25519PublicKey ];
+  };
+
+  testScript = ''
+    start_all()
+
+    backup.wait_for_unit("multi-user.target")
+    server.wait_for_unit("multi-user.target")
+    server.wait_for_open_port(22)
+
+    backup.succeed("rsnapshot -c /etc/rsnapshot.conf daily")
+
+    with subtest("Local directory is backed up"):
+        backup.succeed(
+            "test -f ${snapshotRoot}/daily.0/localhost${localDir}/${localFile}"
+        )
+        assert "${localFileData}" in backup.succeed(
+            "cat ${snapshotRoot}/daily.0/localhost${localDir}/${localFile}"
+        )
+
+    with subtest("Remote directory is backed up"):
+        backup.succeed(
+            "test -f ${snapshotRoot}/daily.0/server${remoteDir}/${remoteFile}"
+        )
+        assert "${remoteFileData}" in backup.succeed(
+            "cat ${snapshotRoot}/daily.0/server${remoteDir}/${remoteFile}"
+        )
+  '';
+}
diff --git a/pkgs/by-name/rs/rsnapshot/package.nix b/pkgs/by-name/rs/rsnapshot/package.nix
index 185028327c88..d5978146bef3 100644
--- a/pkgs/by-name/rs/rsnapshot/package.nix
+++ b/pkgs/by-name/rs/rsnapshot/package.nix
@@ -8,6 +8,7 @@
   logger,
   versionCheckHook,
   nix-update-script,
+  nixosTests,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -41,6 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     updateScript = nix-update-script { };
+    tests.nixos = nixosTests.rsnapshot;
   };
 
   meta = {
