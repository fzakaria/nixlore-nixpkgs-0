From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] cjson: use tag/hash, --replace-fail
Date: Thu, 26 Nov 2026 09:43:26 +0000
Message-ID: <593517.patch.cb7cbb66242a@nixpkgs.nixlore.dev>
In-Reply-To: <593517@nixpkgs.nixlore.dev>
References: <593517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593517/commits/cb7cbb66242ad73ea578da785a4b9d0f92207be3
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cj/cjson/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cj/cjson/package.nix b/pkgs/by-name/cj/cjson/package.nix
index cf274f38bd16..ee4b138dd845 100644
--- a/pkgs/by-name/cj/cjson/package.nix
+++ b/pkgs/by-name/cj/cjson/package.nix
@@ -12,8 +12,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "DaveGamble";
     repo = "cJSON";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-WjgzokT9aHJ7dB40BtmhS7ur1slTuXmemgDimZHLVQM=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-WjgzokT9aHJ7dB40BtmhS7ur1slTuXmemgDimZHLVQM=";
   };
 
   nativeBuildInputs = [ cmake ];
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
     # cJSON actually uses C99 standard, not C89
     # https://github.com/DaveGamble/cJSON/issues/275
     ''
-      substituteInPlace CMakeLists.txt --replace -std=c89 -std=c99
+      substituteInPlace CMakeLists.txt --replace-fail -std=c89 -std=c99
     ''
     # Fix the build with CMake 4.
     #
