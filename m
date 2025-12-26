From: "savedram" <michael.savedra@ovo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clipse: 1.1.0 -> 1.2.0
Date: Fri, 26 Dec 2025 18:52:57 +0000
Message-ID: <474401.patch.fb180a50b387@nixpkgs.nixlore.dev>
In-Reply-To: <474401@nixpkgs.nixlore.dev>
References: <474401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474401/commits/fb180a50b387f4c67e1c40f17a3200a56a1dd429
X-GitHub-Login: savedra1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clipse/package.nix | 73 ++++++++++++++++++++++--------
 pkgs/top-level/all-packages.nix    |  5 ++
 2 files changed, 58 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/cl/clipse/package.nix b/pkgs/by-name/cl/clipse/package.nix
index 5cda92da7892..c4c501eab238 100644
--- a/pkgs/by-name/cl/clipse/package.nix
+++ b/pkgs/by-name/cl/clipse/package.nix
@@ -2,26 +2,59 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  stdenv,
+  enableWayland ? true,
+  enableX11 ? false,
 }:
 
-buildGoModule rec {
+let
   pname = "clipse";
-  version = "1.1.0";
-
-  src = fetchFromGitHub {
-    owner = "savedra1";
-    repo = "clipse";
-    rev = "v${version}";
-    hash = "sha256-yUkHT7SZT7Eudvk1n43V+WGWqUKtXaV+p4ySMK/XzQw=";
-  };
-
-  vendorHash = "sha256-+9uoB/1g4qucdM8RJRs+fSc5hpcgaCK0GrUOFgHWeKo=";
-
-  meta = {
-    description = "Useful clipboard manager TUI for Unix";
-    homepage = "https://github.com/savedra1/clipse";
-    license = lib.licenses.mit;
-    mainProgram = "clipse";
-    maintainers = [ lib.maintainers.savedra1 ];
-  };
-}
+  version = "1.2.0";
+
+  tags =
+    if stdenv.hostPlatform.isDarwin then
+      [ "darwin" ]
+    else if enableWayland then
+      [ "wayland" ]
+    else if enableX11 then
+      [ "linux" ]
+    else
+      [ ];
+
+  cgoEnabled = enableX11 || stdenv.hostPlatform.isDarwin;
+
+  packageName = if enableX11 then "${pname}-x11" else pname;
+in
+(
+  assert lib.assertMsg (
+    stdenv.hostPlatform.isLinux -> (lib.xor enableX11 enableWayland)
+  ) "Exactly one of enableWayland, enableX11 must be true";
+
+  buildGoModule {
+    pname = packageName;
+    inherit version;
+
+    src = fetchFromGitHub {
+      owner = "savedra1";
+      repo = "clipse";
+      rev = "v${version}";
+      hash = "sha256-17ZzmgXm8aJGG4D48wJv+rBCvJZMH3b2trHwhTqwb8s=";
+    };
+
+    vendorHash = "sha256-6lOUSRo1y4u8+8G/L6BvhU052oYrsthqxrsgUtbGhYM=";
+
+    inherit tags;
+
+    env = {
+      CGO_ENABLED = if cgoEnabled then "1" else "0";
+    };
+
+    meta = {
+      description = "Useful clipboard manager TUI for Unix";
+      homepage = "https://github.com/savedra1/clipse";
+      license = lib.licenses.mit;
+      mainProgram = "clipse";
+      maintainers = [ lib.maintainers.savedra1 ];
+    };
+  }
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 69aeee083d1c..72cb18671bc5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14154,4 +14154,9 @@ with pkgs;
   gpac-unstable = callPackage ../by-name/gp/gpac/package.nix {
     releaseChannel = "unstable";
   };
+
+  clipse-x11 = callPackage ../by-name/cl/clipse/package.nix {
+    enableWayland = false;
+    enableX11 = true;
+  };
 }
