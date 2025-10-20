From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xwinmosaic: fix build with cmake4
Date: Mon, 20 Oct 2025 00:56:18 +0000
Message-ID: <453667.patch.15acc3398e4b@nixpkgs.nixlore.dev>
In-Reply-To: <453667@nixpkgs.nixlore.dev>
References: <453667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453667/commits/15acc3398e4b01a570f64cc63b1544a0d945e0a3
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xw/xwinmosaic/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/xw/xwinmosaic/package.nix b/pkgs/by-name/xw/xwinmosaic/package.nix
index a6ce3afe44bb..75ffc31d4bd5 100644
--- a/pkgs/by-name/xw/xwinmosaic/package.nix
+++ b/pkgs/by-name/xw/xwinmosaic/package.nix
@@ -39,6 +39,11 @@ stdenv.mkDerivation rec {
     libXdamage
   ];
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required (VERSION 2.8)" "cmake_minimum_required(VERSION 3.10)"
+  '';
+
   meta = {
     description = "X window switcher drawing a colourful grid";
     license = lib.licenses.bsd2;
