From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] jitsi-videobridge: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:56:55 +0000
Message-ID: <600718.patch.4ae3758220ea@nixpkgs.nixlore.dev>
In-Reply-To: <600718@nixpkgs.nixlore.dev>
References: <600718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600718/commits/4ae3758220eab3e9b2602d68e94ee0f4523055ab
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ji/jitsi-videobridge/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ji/jitsi-videobridge/package.nix b/pkgs/by-name/ji/jitsi-videobridge/package.nix
index 4a74a2d7b7c0..c1d3adb3cb04 100644
--- a/pkgs/by-name/ji/jitsi-videobridge/package.nix
+++ b/pkgs/by-name/ji/jitsi-videobridge/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   makeWrapper,
   dpkg,
+  bashNonInteractive,
   jre_headless,
   openssl,
   nixosTests,
@@ -19,11 +20,17 @@ stdenv.mkDerivation (finalAttrs: {
 
   dontBuild = true;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     dpkg
     makeWrapper
   ];
 
+  # Shebangs of jvb.sh and the other scripts
+  buildInputs = [ bashNonInteractive ];
+
   installPhase = ''
     runHook preInstall
     substituteInPlace usr/share/jitsi-videobridge/jvb.sh \
