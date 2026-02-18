From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/44] i3-ratiosplit: migrate to by-name
Date: Wed, 18 Feb 2026 16:33:08 +0000
Message-ID: <491803.patch.ad995aa53a19@nixpkgs.nixlore.dev>
In-Reply-To: <491803@nixpkgs.nixlore.dev>
References: <491803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491803/commits/ad995aa53a190ef50621bfa04f267d4eb20ecbce
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/i3/i3-ratiosplit.nix      | 31 -------------------
 pkgs/by-name/i3/i3-ratiosplit/package.nix     | 31 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 31 insertions(+), 33 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/i3/i3-ratiosplit.nix
 create mode 100644 pkgs/by-name/i3/i3-ratiosplit/package.nix

diff --git a/pkgs/applications/window-managers/i3/i3-ratiosplit.nix b/pkgs/applications/window-managers/i3/i3-ratiosplit.nix
deleted file mode 100644
index 8ff464a70ce3..000000000000
--- a/pkgs/applications/window-managers/i3/i3-ratiosplit.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "i3-ratiosplit";
-  version = "0.1.0";
-
-  src = fetchFromGitHub {
-    owner = "333fred";
-    repo = "i3-ratiosplit";
-    rev = "v${version}";
-    sha256 = "0yfmr5zk2c2il9d31yjjbr48sqgcq6hp4a99hl5mjm2ajyhy5bz3";
-  };
-
-  cargoHash = "sha256-no5fJ5nlwyS/PVi9J5Ek3c3Rp7A3MflpReo9kwJrj6U=";
-
-  # Currently no tests are implemented, so we avoid building the package twice
-  doCheck = false;
-
-  meta = {
-    description = "Resize newly created windows";
-    mainProgram = "i3-ratiosplit";
-    homepage = "https://github.com/333fred/i3-ratiosplit";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ svrana ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/i3/i3-ratiosplit/package.nix b/pkgs/by-name/i3/i3-ratiosplit/package.nix
new file mode 100644
index 000000000000..8ff464a70ce3
--- /dev/null
+++ b/pkgs/by-name/i3/i3-ratiosplit/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "i3-ratiosplit";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "333fred";
+    repo = "i3-ratiosplit";
+    rev = "v${version}";
+    sha256 = "0yfmr5zk2c2il9d31yjjbr48sqgcq6hp4a99hl5mjm2ajyhy5bz3";
+  };
+
+  cargoHash = "sha256-no5fJ5nlwyS/PVi9J5Ek3c3Rp7A3MflpReo9kwJrj6U=";
+
+  # Currently no tests are implemented, so we avoid building the package twice
+  doCheck = false;
+
+  meta = {
+    description = "Resize newly created windows";
+    mainProgram = "i3-ratiosplit";
+    homepage = "https://github.com/333fred/i3-ratiosplit";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ svrana ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b03ebd4caa8b..eafa9564c838 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9505,8 +9505,6 @@ with pkgs;
 
   sway-contrib = recurseIntoAttrs (callPackages ../applications/misc/sway-contrib { });
 
-  i3-ratiosplit = callPackage ../applications/window-managers/i3/i3-ratiosplit.nix { };
-
   i3blocks = callPackage ../applications/window-managers/i3/blocks.nix { };
 
   i3blocks-gaps = callPackage ../applications/window-managers/i3/blocks-gaps.nix { };
