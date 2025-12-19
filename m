From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] femtolisp: 0-unstable-2024-06-18 -> 0-unstable-2025-12-18
Date: Fri, 19 Dec 2025 02:33:32 +0000
Message-ID: <472251.patch.31ad1e24b94b@nixpkgs.nixlore.dev>
In-Reply-To: <472251@nixpkgs.nixlore.dev>
References: <472251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472251/commits/31ad1e24b94bebe8213ca72adf87c35f2191f23b
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/femtolisp/package.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/fe/femtolisp/package.nix b/pkgs/by-name/fe/femtolisp/package.nix
index a565921eeb95..244cf96dc69a 100644
--- a/pkgs/by-name/fe/femtolisp/package.nix
+++ b/pkgs/by-name/fe/femtolisp/package.nix
@@ -2,28 +2,35 @@
   lib,
   stdenv,
   fetchFromSourcehut,
+  meson,
+  ninja,
   unstableGitUpdater,
 }:
 
 stdenv.mkDerivation {
   pname = "femtolisp";
-  version = "0-unstable-2024-06-18";
+  version = "0-unstable-2025-12-18";
 
   src = fetchFromSourcehut {
     owner = "~ft";
     repo = "femtolisp";
-    rev = "ee58f398fec62d3096b0e01da51a3969ed37a32d";
-    hash = "sha256-pfPD9TNLmrqhvJS/aVVmziMVApsiU5v1nAMqU+Kduzw=";
+    rev = "08f9a4fda14ceb9b1d5879b6631dca02ba818401";
+    hash = "sha256-xbkHlVUEpUOIMzEQy/90jMMD8J6cm0UNHAiCrfDDid8=";
   };
 
   strictDeps = true;
 
   enableParallelBuilding = true;
 
+  nativeBuildInputs = [
+    meson
+    ninja
+  ];
+
   installPhase = ''
     runHook preInstall
 
-    install -Dm755 -t $out/bin/ flisp
+    install -Dm755 -t $out/bin/ sl
 
     runHook postInstall
   '';
@@ -40,6 +47,6 @@ stdenv.mkDerivation {
     maintainers = with lib.maintainers; [ moody ];
     broken = stdenv.hostPlatform.isDarwin;
     platforms = lib.platforms.unix;
-    mainProgram = "flisp";
+    mainProgram = "sl";
   };
 }
