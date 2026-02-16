From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "zlib: 1.3.1.2"
Date: Mon, 16 Feb 2026 15:14:12 +0000
Message-ID: <491075.patch.78524d507463@nixpkgs.nixlore.dev>
In-Reply-To: <491075@nixpkgs.nixlore.dev>
References: <491075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491075/commits/78524d5074634662c4ff46ab5ab36980f4bf7276
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 6613b0c517b58489a507c9ca5285f4d7cee4ad83.

This tag is not meant to be packaged, see
<https://github.com/madler/zlib/discussions/1128>.

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/development/libraries/zlib/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
index 3915db7e7884..2329e91c87e7 100644
--- a/pkgs/development/libraries/zlib/default.nix
+++ b/pkgs/development/libraries/zlib/default.nix
@@ -24,7 +24,7 @@ assert splitStaticOutput -> static;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zlib";
-  version = "1.3.1.2";
+  version = "1.3.1";
 
   src =
     let
@@ -33,11 +33,11 @@ stdenv.mkDerivation (finalAttrs: {
     fetchurl {
       urls = [
         # This URL works for 1.2.13 only; hopefully also for future releases.
-        "https://github.com/madler/zlib/archive/refs/tags/v${version}.tar.gz"
+        "https://github.com/madler/zlib/releases/download/v${version}/zlib-${version}.tar.gz"
         # Stable archive path, but captcha can be encountered, causing hash mismatch.
         "https://www.zlib.net/fossils/zlib-${version}.tar.gz"
       ];
-      hash = "sha256-+/HIR2E2aT5sPx+ibm2MTyyLWlxENAwE3zSdrQLu0J4=";
+      hash = "sha256-mpOyt9/ax3zrpaVYpYDnRmfdb+3kWFuR7vtg8Dty3yM=";
     };
 
   postPatch =
