From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] jibri: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:56:52 +0000
Message-ID: <600718.patch.1ce522b6aec8@nixpkgs.nixlore.dev>
In-Reply-To: <600718@nixpkgs.nixlore.dev>
References: <600718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600718/commits/1ce522b6aec887fcfb90534e4acbdf5b9d488859
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ji/jibri/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ji/jibri/package.nix b/pkgs/by-name/ji/jibri/package.nix
index 2102aeceee37..038f28deeb2e 100644
--- a/pkgs/by-name/ji/jibri/package.nix
+++ b/pkgs/by-name/ji/jibri/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  bashNonInteractive,
   dpkg,
   jdk17_headless,
   makeWrapper,
@@ -31,11 +32,16 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   dontBuild = true;
+  strictDeps = true;
+  __structuredAttrs = true;
   nativeBuildInputs = [
     dpkg
     makeWrapper
   ];
 
+  # Shebangs of the scripts in opt/jitsi/jibri
+  buildInputs = [ bashNonInteractive ];
+
   installPhase = ''
     runHook preInstall
 
