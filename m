From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] jicofo: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:56:53 +0000
Message-ID: <600718.patch.fa52ffe3c2f3@nixpkgs.nixlore.dev>
In-Reply-To: <600718@nixpkgs.nixlore.dev>
References: <600718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600718/commits/fa52ffe3c2f3b77d0d7c721f01847bdb643d2a48
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ji/jicofo/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ji/jicofo/package.nix b/pkgs/by-name/ji/jicofo/package.nix
index a807c49459ab..8bc3f350fa54 100644
--- a/pkgs/by-name/ji/jicofo/package.nix
+++ b/pkgs/by-name/ji/jicofo/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   dpkg,
+  bashNonInteractive,
   jre_headless,
   nixosTests,
 }:
@@ -17,8 +18,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   dontBuild = true;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ dpkg ];
 
+  # Shebangs of jicofo.sh, collect-dump-logs.sh and the init script
+  buildInputs = [ bashNonInteractive ];
+
   installPhase = ''
     runHook preInstall
     substituteInPlace usr/share/jicofo/jicofo.sh \
