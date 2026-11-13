From: "Jan-Florian Hilgenberg" <florianhilgenberg@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] naps2: launch the scanner sharing server through PATH
Date: Fri, 13 Nov 2026 11:54:14 +0000
Message-ID: <587630.patch.1b3c61fc2ed9@nixpkgs.nixlore.dev>
In-Reply-To: <587630@nixpkgs.nixlore.dev>
References: <587630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587630/commits/1b3c61fc2ed93d64e59c842e41355071e1fd8213
X-GitHub-Login: vacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The systemd user unit that NAPS2 generates for its scanner sharing
server used Environment.ProcessPath as the command.  On Nix that is
the bare binary in $out/lib/naps2, bypassing the wrapper in $out/bin
that sets LD_LIBRARY_PATH, so the service died with a
DllNotFoundException.  Any store path in the unit also goes stale on
the next update and breaks once the old path is garbage collected.

Point ExecStart at /usr/bin/env naps2 server instead.  env resolves the
name at service start via the PATH of the systemd user manager, which on
NixOS holds the stable profile directories (/run/current-system/sw/bin,
/etc/profiles/per-user/<name>/bin, ~/.nix-profile/bin) seeded via
pam_env.  The unit survives updates for systemPackages,
users.users.<name>.packages and home-manager installs alike, and lands
on the wrapper, so the service gets the environment it needs.

Elsewhere env resolves to the same binary Environment.ProcessPath
returned (e.g. /usr/bin/naps2), so the change is inert off Nix.

Assisted-by: OpenCode (minimax-m3)
---
 pkgs/by-name/na/naps2/03-service-exec-path.patch | 12 ++++++++++++
 pkgs/by-name/na/naps2/package.nix                |  1 +
 2 files changed, 13 insertions(+)
 create mode 100644 pkgs/by-name/na/naps2/03-service-exec-path.patch

diff --git a/pkgs/by-name/na/naps2/03-service-exec-path.patch b/pkgs/by-name/na/naps2/03-service-exec-path.patch
new file mode 100644
index 000000000000..c77a73c02e42
--- /dev/null
+++ b/pkgs/by-name/na/naps2/03-service-exec-path.patch
@@ -0,0 +1,12 @@
+diff --git a/NAPS2.Lib.Gtk/Platform/LinuxServiceManager.cs b/NAPS2.Lib.Gtk/Platform/LinuxServiceManager.cs
+--- a/NAPS2.Lib.Gtk/Platform/LinuxServiceManager.cs
++++ b/NAPS2.Lib.Gtk/Platform/LinuxServiceManager.cs
+@@ -25,7 +25,7 @@
+                           Type=simple
+                           Restart=always
+                           RestartSec=1
+-                          ExecStart={Environment.ProcessPath} server
++                          ExecStart=/usr/bin/env naps2 server
+                           KillMode=process
+
+                           [Install]
diff --git a/pkgs/by-name/na/naps2/package.nix b/pkgs/by-name/na/naps2/package.nix
index 9588ec3f5e1f..9688fc3c4497 100644
--- a/pkgs/by-name/na/naps2/package.nix
+++ b/pkgs/by-name/na/naps2/package.nix
@@ -27,6 +27,7 @@ buildDotnetModule rec {
   patches = [
     ./01-donate-button.patch
     ./02-button-dpi.patch
+    ./03-service-exec-path.patch
   ];
 
   projectFile = "NAPS2.App.Gtk/NAPS2.App.Gtk.csproj";
