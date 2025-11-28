From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openwith: move to by-name, use darwinArch
Date: Fri, 28 Nov 2025 10:17:43 +0000
Message-ID: <465900.patch.8c7bd519adcc@nixpkgs.nixlore.dev>
In-Reply-To: <465900@nixpkgs.nixlore.dev>
References: <465900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465900/commits/8c7bd519adccf2feb7f8ea022909ee3126458b06
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openwith/package.nix         | 42 ++++++++++++++++++++
 pkgs/os-specific/darwin/openwith/default.nix | 42 --------------------
 pkgs/top-level/darwin-aliases.nix            |  1 +
 pkgs/top-level/darwin-packages.nix           |  2 -
 4 files changed, 43 insertions(+), 44 deletions(-)
 create mode 100644 pkgs/by-name/op/openwith/package.nix
 delete mode 100644 pkgs/os-specific/darwin/openwith/default.nix

diff --git a/pkgs/by-name/op/openwith/package.nix b/pkgs/by-name/op/openwith/package.nix
new file mode 100644
index 000000000000..ef5ffa15875f
--- /dev/null
+++ b/pkgs/by-name/op/openwith/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  swiftPackages,
+  fetchFromGitHub,
+}:
+
+let
+  inherit (swiftPackages) stdenv swift;
+  inherit (stdenv.hostPlatform) darwinArch;
+in
+stdenv.mkDerivation {
+  pname = "openwith";
+  version = "unstable-2022-10-28";
+
+  src = fetchFromGitHub {
+    owner = "jdek";
+    repo = "openwith";
+    rev = "a8a99ba0d1cabee7cb470994a1e2507385c30b6e";
+    hash = "sha256-lysleg3qM2MndXeKjNk+Y9Tkk40urXA2ZdxY5KZNANo=";
+  };
+
+  nativeBuildInputs = [ swift ];
+
+  makeFlags = [ "openwith_${darwinArch}" ];
+
+  installPhase = ''
+    runHook preInstall
+    install openwith_${darwinArch} -D $out/bin/openwith
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Utility to specify which application bundle should open specific file extensions";
+    homepage = "https://github.com/jdek/openwith";
+    license = licenses.unlicense;
+    maintainers = with maintainers; [ zowoq ];
+    platforms = [
+      "aarch64-darwin"
+      "x86_64-darwin"
+    ];
+  };
+}
diff --git a/pkgs/os-specific/darwin/openwith/default.nix b/pkgs/os-specific/darwin/openwith/default.nix
deleted file mode 100644
index e0b559af2836..000000000000
--- a/pkgs/os-specific/darwin/openwith/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  swiftPackages,
-  fetchFromGitHub,
-}:
-
-let
-  inherit (swiftPackages) stdenv swift;
-  arch = if stdenv.hostPlatform.isAarch64 then "arm64" else "x86_64";
-in
-stdenv.mkDerivation {
-  pname = "openwith";
-  version = "unstable-2022-10-28";
-
-  src = fetchFromGitHub {
-    owner = "jdek";
-    repo = "openwith";
-    rev = "a8a99ba0d1cabee7cb470994a1e2507385c30b6e";
-    hash = "sha256-lysleg3qM2MndXeKjNk+Y9Tkk40urXA2ZdxY5KZNANo=";
-  };
-
-  nativeBuildInputs = [ swift ];
-
-  makeFlags = [ "openwith_${arch}" ];
-
-  installPhase = ''
-    runHook preInstall
-    install openwith_${arch} -D $out/bin/openwith
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "Utility to specify which application bundle should open specific file extensions";
-    homepage = "https://github.com/jdek/openwith";
-    license = licenses.unlicense;
-    maintainers = with maintainers; [ zowoq ];
-    platforms = [
-      "aarch64-darwin"
-      "x86_64-darwin"
-    ];
-  };
-}
diff --git a/pkgs/top-level/darwin-aliases.nix b/pkgs/top-level/darwin-aliases.nix
index cb0f6d7c6d47..2d4608cc2201 100644
--- a/pkgs/top-level/darwin-aliases.nix
+++ b/pkgs/top-level/darwin-aliases.nix
@@ -138,6 +138,7 @@ stubs
   ### O ###
 
   opencflite = pkgs.opencflite; # added 2024-05-02
+  openwith = pkgs.openwith; # added 2025-11-28
 
   ### P ###
   postLinkSignHook = throw "'darwin.postLinkSignHook' has been removed because it is obsolete"; # added 2025-02-23
diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
index 39e6be57b96d..3bf0437b183f 100644
--- a/pkgs/top-level/darwin-packages.nix
+++ b/pkgs/top-level/darwin-packages.nix
@@ -116,8 +116,6 @@ makeScopeWithSplicing' {
 
         lsusb = callPackage ../os-specific/darwin/lsusb { };
 
-        openwith = callPackage ../os-specific/darwin/openwith { };
-
         trash = callPackage ../os-specific/darwin/trash { };
 
         inherit (self.file_cmds) xattr;
