From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libtorrent-rasterbar-1_2_x: 1.2.19 -> 1.2.20
Date: Mon, 23 Nov 2026 16:21:19 +0000
Message-ID: <592180.patch.c2bcd7f2cd6e@nixpkgs.nixlore.dev>
In-Reply-To: <592180@nixpkgs.nixlore.dev>
References: <592180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592180/commits/c2bcd7f2cd6e50e7c38678cf7d5ab1c4b9cd3f17
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../li/libtorrent-rasterbar-1_2_x/package.nix        | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libtorrent-rasterbar-1_2_x/package.nix b/pkgs/by-name/li/libtorrent-rasterbar-1_2_x/package.nix
index 7f217a4ab320..06549f87e611 100644
--- a/pkgs/by-name/li/libtorrent-rasterbar-1_2_x/package.nix
+++ b/pkgs/by-name/li/libtorrent-rasterbar-1_2_x/package.nix
@@ -15,7 +15,7 @@
 }:
 
 let
-  version = "1.2.19";
+  version = "1.2.20";
 
   # Make sure we override python, so the correct version is chosen
   # for the bindings, if overridden
@@ -43,10 +43,16 @@ stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "arvidn";
     repo = "libtorrent";
-    rev = "v${version}";
-    hash = "sha256-HkpaOCBL+0Kc7M9DmnW2dUGC+b60a7n5n3i1SyRfkb4=";
+    tag = "v${version}";
+    hash = "sha256-ImiCxOXIBXJ0L2NdPCVUUd73y6/OekwQZcjChVANc1M=";
   };
 
+  # 1.2.20 quotes the version, which setuptools can't parse
+  postPatch = ''
+    substituteInPlace bindings/python/setup.cfg \
+      --replace-fail 'version = "${version}",' 'version = ${version}'
+  '';
+
   enableParallelBuilding = true;
 
   env.SETUPTOOLS_USE_DISTUTILS = "stdlib";
