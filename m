From: "DannyDannyDanny" <dth@taiga.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] love2d: format nix code
Date: Sat, 20 Sep 2025 10:56:29 +0000
Message-ID: <444598.patch.0edf59d15307@nixpkgs.nixlore.dev>
In-Reply-To: <444598@nixpkgs.nixlore.dev>
References: <444598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444598/commits/0edf59d153074d5cffa85571c9a57b2ab57d64fa
X-GitHub-Login: DannyDannyDanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/love/11.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/love/11.nix b/pkgs/development/interpreters/love/11.nix
index 31a074e5ebab..513d4550e17f 100644
--- a/pkgs/development/interpreters/love/11.nix
+++ b/pkgs/development/interpreters/love/11.nix
@@ -54,7 +54,8 @@ stdenv.mkDerivation rec {
     libtheora
     which
     libtool
-  ] ++ lib.optionals stdenv.isLinux [
+  ]
+  ++ lib.optionals stdenv.isLinux [
     xorg.libX11 # SDL2 optional depend, for SDL_syswm.h
     libGLU
     libGL
@@ -73,7 +74,7 @@ stdenv.mkDerivation rec {
     substituteInPlace libtool \
       --replace "-bundle" "-dynamiclib" \
       --replace "-Wl,-bundle" "-Wl,-dynamiclib"
-    
+
     substituteInPlace src/love.cpp \
       --replace "love::macosx::checkDropEvents()" "std::string(\"\")" \
       --replace "love::macosx::getLoveInResources()" "std::string(\"\")"
