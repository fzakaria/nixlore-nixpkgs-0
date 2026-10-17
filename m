From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.marshmallow: disable overflow test on 32 bit
Date: Sat, 17 Oct 2026 02:43:46 +0000
Message-ID: <575094.patch.445df14c7f10@nixpkgs.nixlore.dev>
In-Reply-To: <575094@nixpkgs.nixlore.dev>
References: <575094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575094/commits/445df14c7f10231d3312c775e8964afeb9a3d49c
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/marshmallow/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/marshmallow/default.nix b/pkgs/development/python-modules/marshmallow/default.nix
index 52f5633415f6..ed3ab77dd8f2 100644
--- a/pkgs/development/python-modules/marshmallow/default.nix
+++ b/pkgs/development/python-modules/marshmallow/default.nix
@@ -31,7 +31,7 @@ buildPythonPackage rec {
     simplejson
   ];
 
-  disabledTests = lib.optionals stdenv.hostPlatform.isx86_32 [
+  disabledTests = lib.optionals stdenv.hostPlatform.is32bit [
     # Raises a slightly different error than upstream expects: 'Timestamp is too large' instead of 'out of range'
     "test_from_timestamp_with_overflow_value"
   ];
