From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zlib: do not put both static and shared dir in `zlib.pc`
Date: Thu, 15 Oct 2026 12:16:26 +0000
Message-ID: <574432.patch.740730748ec2@nixpkgs.nixlore.dev>
In-Reply-To: <574432@nixpkgs.nixlore.dev>
References: <574432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574432/commits/740730748ec2fb63c2c7165fe3a163a9d2a2ffa3
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/zlib/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
index a29061bee218..f9e70611da88 100644
--- a/pkgs/development/libraries/zlib/default.nix
+++ b/pkgs/development/libraries/zlib/default.nix
@@ -62,6 +62,8 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'ARFLAGS="-o"' 'ARFLAGS="-r"'
     substituteInPlace win32/zlib.def \
       --replace-fail 'gzopen_w' ""
+    substituteInPlace zlib.pc.in \
+      --replace-fail 'Libs: -L''${libdir} -L''${sharedlibdir} -lz' 'Libs: -L''${${lib.optionalString shared "shared"}libdir} -lz'
   '';
 
   strictDeps = true;
