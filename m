From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lzbench: fix license
Date: Tue, 22 Jul 2025 22:21:49 +0000
Message-ID: <427583.patch.bad9028f071b@nixpkgs.nixlore.dev>
In-Reply-To: <427583@nixpkgs.nixlore.dev>
References: <427583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427583/commits/bad9028f071b1ed6941dba1b09cf4ee9f425ca0a
X-GitHub-Login: Videl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/by-name/lz/lzbench/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/lz/lzbench/package.nix b/pkgs/by-name/lz/lzbench/package.nix
index f688258a4403..b3724e23ed2f 100644
--- a/pkgs/by-name/lz/lzbench/package.nix
+++ b/pkgs/by-name/lz/lzbench/package.nix
@@ -25,7 +25,10 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     inherit (src.meta) homepage;
     description = "In-memory benchmark of open-source LZ77/LZSS/LZMA compressors";
-    license = licenses.free;
+    license = with licenses; [
+      gpl2Only
+      gpl3Only
+    ];
     platforms = platforms.all;
     maintainers = with lib.maintainers; [ videl ];
     mainProgram = "lzbench";
