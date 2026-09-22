From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ntopng: 6.6 -> 7.0
Date: Tue, 22 Sep 2026 17:37:13 +0000
Message-ID: <565944.patch.83afc2f71913@nixpkgs.nixlore.dev>
In-Reply-To: <565944@nixpkgs.nixlore.dev>
References: <565944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565944/commits/83afc2f71913ba074bff587875525d9273085659
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes:
https://github.com/ntop/ntopng/releases/tag/7.0
---
 pkgs/by-name/nt/ntopng/package.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/nt/ntopng/package.nix b/pkgs/by-name/nt/ntopng/package.nix
index 66925afc51a2..7182407e435f 100644
--- a/pkgs/by-name/nt/ntopng/package.nix
+++ b/pkgs/by-name/nt/ntopng/package.nix
@@ -24,30 +24,20 @@
   which,
   zeromq,
   cmake,
-  fetchpatch,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ntopng";
-  version = "6.6";
+  version = "7.0";
 
   src = fetchFromGitHub {
     owner = "ntop";
     repo = "ntopng";
     tag = finalAttrs.version;
-    hash = "sha256-BYJtsEuxmo6jzqCoC/A5vDAiFSGqy8XFyqooGDTZE40=";
+    hash = "sha256-46cqNr3sLa5Xy8PbddofxRjCCvUFeHPlOihgd+5qBE0=";
     fetchSubmodules = true;
   };
 
-  patches = [
-    # Fix CVE-2026-86091 CVE-2026-86090
-    (fetchpatch {
-      name = "CVE-2026-86090-CVE-2026-86091.patch";
-      url = "https://github.com/ntop/ntopng/commit/7d830f31af367745431c5d92e2e82fc432f6bdd8.patch";
-      hash = "sha256-8N0q/Ekd5ni1jxZh8Jatipz+z57r1jqu/77o/oI/FuE=";
-    })
-  ];
-
   preConfigure = ''
     substituteInPlace Makefile.in \
       --replace "/bin/rm" "rm"
