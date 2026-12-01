From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] opengothic: backport fix for null std::string in cpu32
Date: Tue, 01 Dec 2026 20:26:56 +0000
Message-ID: <596247.patch.8c49e00bb6a4@nixpkgs.nixlore.dev>
In-Reply-To: <596247@nixpkgs.nixlore.dev>
References: <596247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596247/commits/8c49e00bb6a4fbeaa69420d4a55709180df22c0e
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/op/opengothic/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/op/opengothic/package.nix b/pkgs/by-name/op/opengothic/package.nix
index e8c6f5f6a700..42beafece03e 100644
--- a/pkgs/by-name/op/opengothic/package.nix
+++ b/pkgs/by-name/op/opengothic/package.nix
@@ -2,6 +2,7 @@
   alsa-lib,
   cmake,
   fetchFromGitHub,
+  fetchpatch,
   glslang,
   lib,
   libglvnd,
@@ -26,6 +27,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-6HCBmSjzV3nVDuD/7im6NtWLkDu+V+in2lUloEhp3Cc=";
   };
 
+  patches = [
+    # fix typo in cpu32 (popString returned a std::string built from a null pointer)
+    (fetchpatch {
+      url = "https://github.com/Try/OpenGothic/commit/c330012e8cd9568f177360f8da9bcd66ff89c5e9.patch";
+      hash = "sha256-mkGynAcBGNm5wEFVGrQ+2DjAX/z9CHkiaOUyosb551s=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     glslang
