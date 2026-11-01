From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ansel: remove dead code
Date: Sun, 01 Nov 2026 00:08:19 +0000
Message-ID: <581597.patch.cd88b672b9d0@nixpkgs.nixlore.dev>
In-Reply-To: <581597@nixpkgs.nixlore.dev>
References: <581597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581597/commits/cd88b672b9d05915ab695b492a149211b34419e4
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ansel/package.nix | 17 -----------------
 1 file changed, 17 deletions(-)

diff --git a/pkgs/by-name/an/ansel/package.nix b/pkgs/by-name/an/ansel/package.nix
index 8fa03f261c32..9354c3a22088 100644
--- a/pkgs/by-name/an/ansel/package.nix
+++ b/pkgs/by-name/an/ansel/package.nix
@@ -62,23 +62,6 @@
   wrapGAppsHook3,
   x265,
 }:
-
-let
-  # requires libavif 0.x, see https://github.com/aurelienpierreeng/ansel/blob/e2c4a0a60cd80f741dd3d3c6ab72be9ac11234fb/src/CMakeLists.txt#L356
-  libavif_0_11 = libavif.overrideAttrs rec {
-    version = "0.11.1";
-
-    src = fetchFromGitHub {
-      owner = "AOMediaCodec";
-      repo = "libavif";
-      tag = "v${version}";
-      hash = "sha256-mUi0DU99XV3FzUZ8/9uJZU+W3fc6Bk6+y6Z78IRZ9Qs=";
-    };
-
-    patches = [ ];
-    doCheck = false;
-  };
-in
 stdenv.mkDerivation {
   pname = "ansel";
   version = "0-unstable-2026-10-30";
