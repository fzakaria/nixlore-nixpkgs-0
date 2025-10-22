From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webrtc-audio-processing_0_3: do not break patches
Date: Wed, 22 Oct 2025 00:41:11 +0000
Message-ID: <454403.patch.3f9b779ba699@nixpkgs.nixlore.dev>
In-Reply-To: <454403@nixpkgs.nixlore.dev>
References: <454403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454403/commits/3f9b779ba699bc044d351f3e56860fa027acc52a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webrtc-audio-processing_0_3/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/we/webrtc-audio-processing_0_3/package.nix b/pkgs/by-name/we/webrtc-audio-processing_0_3/package.nix
index b64d19521905..8f2d5bcb4c1a 100644
--- a/pkgs/by-name/we/webrtc-audio-processing_0_3/package.nix
+++ b/pkgs/by-name/we/webrtc-audio-processing_0_3/package.nix
@@ -52,7 +52,7 @@ stdenv.mkDerivation rec {
     pkg-config
   ];
 
-  patchPhase = lib.optionalString stdenv.hostPlatform.isMusl ''
+  postPatch = lib.optionalString stdenv.hostPlatform.isMusl ''
     substituteInPlace webrtc/base/checks.cc --replace 'defined(__UCLIBC__)' 1
   '';
 
