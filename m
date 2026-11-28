From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asleap: 0-unstable-2021-06-21 -> 2.5
Date: Sat, 28 Nov 2026 20:47:55 +0000
Message-ID: <594709.patch.a6083e457095@nixpkgs.nixlore.dev>
In-Reply-To: <594709@nixpkgs.nixlore.dev>
References: <594709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594709/commits/a6083e457095d6d30de09c12b6435fd0ed5dbbd8
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original upstream repo(https://github.com/joswr1ght/asleap) says
this fork(https://github.com/OscarAkaElvis/asleap) should be used as the
official replacement. The good thing is that it has actual releases and
we can remove a lot of the custom stuff. Also double-checked and updated
metadata and such.
---
 pkgs/by-name/as/asleap/package.nix | 32 ++++++++++--------------------
 1 file changed, 11 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/as/asleap/package.nix b/pkgs/by-name/as/asleap/package.nix
index a4846f0878ff..e595b433e0b0 100644
--- a/pkgs/by-name/as/asleap/package.nix
+++ b/pkgs/by-name/as/asleap/package.nix
@@ -4,46 +4,36 @@
   fetchFromGitHub,
   openssl,
   libpcap,
-  libxcrypt,
   nix-update-script,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "asleap";
-  version = "0-unstable-2021-06-21";
+  version = "2.5";
 
   src = fetchFromGitHub {
-    owner = "zackw";
+    owner = "OscarAkaElvis";
     repo = "asleap";
-    rev = "eb3bd42098cba42b65f499c9d8c73d890861b94f";
-    hash = "sha256-S6jS0cg9tHSfmP6VHyISkXJxczhPx3HDdxT46c+YmE8=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Xhj+yhmWX0blFkmVLVERYoz7SKCNrOrQoBmlXC0Vz24=";
   };
 
   buildInputs = [
     openssl
     libpcap
-    libxcrypt
   ];
 
-  installPhase = ''
-    runHook preInstall
+  env.PREFIX = placeholder "out";
 
-    install -Dm755 asleap $out/bin/asleap
-    install -Dm755 genkeys $out/bin/genkeys
-
-    runHook postInstall
-  '';
-
-  passthru.updateScript = nix-update-script {
-    extraArgs = [ "--version=branch=zack/no-external-crypto" ];
-  };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
-    homepage = "https://github.com/zackw/asleap";
-    description = "Recovers weak LEAP and PPTP passwords";
+    changelog = "https://github.com/OscarAkaElvis/asleap/releases/tag/v${finalAttrs.version}";
+    homepage = "https://github.com/OscarAkaElvis/asleap";
+    description = "Cisco LEAP and Generic MS-CHAPv2 Dictionary Attack";
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [ pyrox0 ];
     mainProgram = "asleap";
     platforms = lib.platforms.linux;
   };
-}
+})
