From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] yyjson: 0.12.0 -> 0.13.0
Date: Mon, 19 Oct 2026 11:52:15 +0000
Message-ID: <575971.patch.41738cc4a7cf@nixpkgs.nixlore.dev>
In-Reply-To: <575971@nixpkgs.nixlore.dev>
References: <575971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575971/commits/41738cc4a7cf5071a8bc4cc9075b23933ff78cc0
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yy/yyjson/package.nix | 17 +++--------------
 1 file changed, 3 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/yy/yyjson/package.nix b/pkgs/by-name/yy/yyjson/package.nix
index 7e53479d06c2..75d15b978f18 100644
--- a/pkgs/by-name/yy/yyjson/package.nix
+++ b/pkgs/by-name/yy/yyjson/package.nix
@@ -2,32 +2,21 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "yyjson";
-  version = "0.12.0";
+  version = "0.13.0";
 
   src = fetchFromGitHub {
     owner = "ibireme";
     repo = "yyjson";
     tag = finalAttrs.version;
-    hash = "sha256-1CYnEgUMUc7eqdkv6M/KyL/MdVQBMov9HgLCycF6++w=";
+    hash = "sha256-N/lVqkgko/4PRs596NtF/MyqAdO/I+QJvkVnCJWEE3I=";
   };
 
-  nativeBuildInputs = [
-    cmake
-  ];
-
-  patches = [
-    # https://github.com/ibireme/yyjson/pull/295
-    (fetchpatch {
-      url = "https://github.com/ibireme/yyjson/commit/bef00cb5fe1929944cc13dec13f0f23fa4ad568b.patch";
-      hash = "sha256-oRFN95sgLqiwCzxvC3G4CFsD6sJtI5NeBWp4/WeaKCc=";
-    })
-  ];
+  nativeBuildInputs = [ cmake ];
 
   meta = {
     description = "Fastest JSON library in C";
