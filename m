From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] peertubePlugins: init
Date: Sun, 28 Dec 2025 20:16:46 +0000
Message-ID: <474874.patch.0ccedd173ced@nixpkgs.nixlore.dev>
In-Reply-To: <474874@nixpkgs.nixlore.dev>
References: <474874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474874/commits/0ccedd173ced8917a79e3384a2e2c5a45060ea5a
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/pe/peertube/plugins/default.nix | 22 ++++++++++++++++++++
 pkgs/by-name/pe/peertube/plugins/update.sh   | 20 ++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 3 files changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/pe/peertube/plugins/default.nix
 create mode 100644 pkgs/by-name/pe/peertube/plugins/update.sh

diff --git a/pkgs/by-name/pe/peertube/plugins/default.nix b/pkgs/by-name/pe/peertube/plugins/default.nix
new file mode 100644
index 000000000000..3b9811dc031b
--- /dev/null
+++ b/pkgs/by-name/pe/peertube/plugins/default.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  callPackage,
+  unstableGitUpdater,
+}:
+let
+  root = ./.;
+  call =
+    name:
+    (callPackage (root + "/${name}") { })
+    // {
+      passthru.updateScript = [
+        ./update.sh
+        (unstableGitUpdater { })
+      ];
+    };
+in
+lib.pipe root [
+  builtins.readDir
+  (lib.filterAttrs (_: type: type == "directory"))
+  (builtins.mapAttrs (name: _: call name))
+]
diff --git a/pkgs/by-name/pe/peertube/plugins/update.sh b/pkgs/by-name/pe/peertube/plugins/update.sh
new file mode 100644
index 000000000000..41227b203736
--- /dev/null
+++ b/pkgs/by-name/pe/peertube/plugins/update.sh
@@ -0,0 +1,20 @@
+#! /usr/bin/env nix-shell
+#! nix-shell -i bash -p nix-update
+# Once  https://github.com/Mic92/nix-update/issues/281 is resolved, the usage of
+# this script can be replaced with:
+#
+# ```nix
+# passthru.updateScript = nix-update-script {
+#   extraArgs = [ "--version=branch" ];
+# };
+# ```
+#
+
+set -euo pipefail
+
+# Run `unstableGitUpdater`. the script and arguments for running it
+# should be passed to this script.
+eval $@
+
+# Handle `npmDepsHash`
+nix-update --version=skip $UPDATE_NIX_ATTR_PATH
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a81eb492ecac..0c8cbbabfe97 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9186,6 +9186,8 @@ with pkgs;
     modules = [ ];
   };
 
+  peertubePlugins = recurseIntoAttrs (callPackage ../by-name/pe/peertube/plugins { });
+
   system-sendmail = lowPrio (callPackage ../servers/mail/system-sendmail { });
 
   # PulseAudio daemons
