From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] spirv-tools: enable strictDeps and structuredAttrs
Date: Fri, 04 Dec 2026 07:54:04 +0000
Message-ID: <597390.patch.34e227261ae6@nixpkgs.nixlore.dev>
In-Reply-To: <597390@nixpkgs.nixlore.dev>
References: <597390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597390/commits/34e227261ae6c1980685c16c1af5abd2c9ad66c7
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spirv-tools/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/sp/spirv-tools/package.nix b/pkgs/by-name/sp/spirv-tools/package.nix
index e59feabbbff5..0ed058761647 100644
--- a/pkgs/by-name/sp/spirv-tools/package.nix
+++ b/pkgs/by-name/sp/spirv-tools/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   abseil-cpp,
+  bashNonInteractive,
   cmake,
   ctestCheckHook,
   gtest,
@@ -50,11 +51,17 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     python3
   ];
 
+  # Shebang of bin/spirv-lesspipe.sh
+  buildInputs = lib.optional (lib.meta.availableOn stdenv.hostPlatform bashNonInteractive) bashNonInteractive;
+
   nativeCheckInputs = [
     ctestCheckHook
   ];
