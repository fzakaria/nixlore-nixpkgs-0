From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] jhiccup: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:41:43 +0000
Message-ID: <600708.patch.3762506fd68c@nixpkgs.nixlore.dev>
In-Reply-To: <600708@nixpkgs.nixlore.dev>
References: <600708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600708/commits/3762506fd68cfe8bb280954857198922fe636e73
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jh/jhiccup/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/jh/jhiccup/package.nix b/pkgs/by-name/jh/jhiccup/package.nix
index c0bf87a17d61..a2747e2ea942 100644
--- a/pkgs/by-name/jh/jhiccup/package.nix
+++ b/pkgs/by-name/jh/jhiccup/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchzip,
+  bashNonInteractive,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -13,6 +14,12 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "1hsvi8wjh615fnjf75h7b5afp04chqcgvini30vfcn3m9a5icbgy";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Shebangs of bin/jHiccup and bin/jHiccupLogProcessor
+  buildInputs = [ bashNonInteractive ];
+
   dontConfigure = true;
   buildPhase = ":";
   installPhase = ''
