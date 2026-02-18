From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/44] workstyle: migrate to by-name
Date: Wed, 18 Feb 2026 16:33:28 +0000
Message-ID: <491803.patch.4659541e91f0@nixpkgs.nixlore.dev>
In-Reply-To: <491803@nixpkgs.nixlore.dev>
References: <491803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491803/commits/4659541e91f0c2c67526bb7d59e052d9aa61be0d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/i3/workstyle.nix          | 29 -------------------
 pkgs/by-name/wo/workstyle/package.nix         | 29 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 29 insertions(+), 31 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/i3/workstyle.nix
 create mode 100644 pkgs/by-name/wo/workstyle/package.nix

diff --git a/pkgs/applications/window-managers/i3/workstyle.nix b/pkgs/applications/window-managers/i3/workstyle.nix
deleted file mode 100644
index bd519d92f5b1..000000000000
--- a/pkgs/applications/window-managers/i3/workstyle.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-}:
-
-rustPlatform.buildRustPackage {
-  pname = "workstyle";
-  version = "unstable-2023-08-23";
-
-  src = fetchFromGitHub {
-    owner = "pierrechevalier83";
-    repo = "workstyle";
-    rev = "8bde72d9a9dd67e0fc7c0545faca53df23ed3753";
-    sha256 = "sha256-yhnt7edhgVy/cZ6FpF6AZWPoeMeEKTXP+87no2KeIYU=";
-  };
-
-  cargoHash = "sha256-es8kS1w71TuQ1pKb4/wXtpukWEBqUJUA+GX3uXOYbtU=";
-
-  doCheck = false; # No tests
-
-  meta = {
-    description = "Sway workspaces with style";
-    homepage = "https://github.com/pierrechevalier83/workstyle";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ FlorianFranzen ];
-    mainProgram = "workstyle";
-  };
-}
diff --git a/pkgs/by-name/wo/workstyle/package.nix b/pkgs/by-name/wo/workstyle/package.nix
new file mode 100644
index 000000000000..bd519d92f5b1
--- /dev/null
+++ b/pkgs/by-name/wo/workstyle/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "workstyle";
+  version = "unstable-2023-08-23";
+
+  src = fetchFromGitHub {
+    owner = "pierrechevalier83";
+    repo = "workstyle";
+    rev = "8bde72d9a9dd67e0fc7c0545faca53df23ed3753";
+    sha256 = "sha256-yhnt7edhgVy/cZ6FpF6AZWPoeMeEKTXP+87no2KeIYU=";
+  };
+
+  cargoHash = "sha256-es8kS1w71TuQ1pKb4/wXtpukWEBqUJUA+GX3uXOYbtU=";
+
+  doCheck = false; # No tests
+
+  meta = {
+    description = "Sway workspaces with style";
+    homepage = "https://github.com/pierrechevalier83/workstyle";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ FlorianFranzen ];
+    mainProgram = "workstyle";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2cffaaeac17a..fadf807cd137 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9505,8 +9505,6 @@ with pkgs;
 
   sway-contrib = recurseIntoAttrs (callPackages ../applications/misc/sway-contrib { });
 
-  workstyle = callPackage ../applications/window-managers/i3/workstyle.nix { };
-
   wmfocus = callPackage ../applications/window-managers/i3/wmfocus.nix { };
 
   ikiwiki = callPackage ../applications/misc/ikiwiki {
