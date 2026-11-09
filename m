From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ricochet-refresh: 3.0.45 -> 3.0.47
Date: Mon, 09 Nov 2026 17:03:18 +0000
Message-ID: <585582.patch.a2179bcef879@nixpkgs.nixlore.dev>
In-Reply-To: <585582@nixpkgs.nixlore.dev>
References: <585582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585582/commits/a2179bcef8791ab6ca2ba941bceb6b74cb2468c2
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: AhmedAmrNabil <ahmedamr24680@gmail.com>
Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/ri/ricochet-refresh/package.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ri/ricochet-refresh/package.nix b/pkgs/by-name/ri/ricochet-refresh/package.nix
index b7a7a2cebe8e..feb821c5e773 100644
--- a/pkgs/by-name/ri/ricochet-refresh/package.nix
+++ b/pkgs/by-name/ri/ricochet-refresh/package.nix
@@ -2,25 +2,30 @@
   lib,
   stdenv,
   fetchFromGitHub,
+
   qt5,
   openssl,
+  fmt_9,
   tor,
+
   # https://github.com/blueprint-freespeech/ricochet-refresh/issues/178
   protobuf_21,
   pkg-config,
   cmake,
+
+  gitUpdater,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ricochet-refresh";
-  version = "3.0.45";
+  version = "3.0.47";
 
   src = fetchFromGitHub {
     owner = "blueprint-freespeech";
     repo = "ricochet-refresh";
     tag = "v${finalAttrs.version}-release";
     fetchSubmodules = true;
-    hash = "sha256-zfQF7DT+RSpD/uquknywaogq51i/lCXfmyDaKE9HjRk=";
+    hash = "sha256-UFo3oz+A2/yiRx42W2KoxEtilxtZtKPW6v3gje/N9tY=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src";
@@ -36,6 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
       qtwayland
     ])
     ++ [
+      fmt_9
       openssl
       protobuf_21
     ];
@@ -62,9 +68,14 @@ stdenv.mkDerivation (finalAttrs: {
   # https://github.com/blueprint-freespeech/ricochet-refresh/blob/main/BUILDING.md
   cmakeFlags = [
     (lib.cmakeBool "RICOCHET_REFRESH_INSTALL_DESKTOP" true)
-    (lib.cmakeBool "USE_SUBMODULE_FMT" true)
+    (lib.cmakeBool "USE_SUBMODULE_FMT" false)
   ];
 
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "v";
+    rev-suffix = "-release";
+  };
+
   meta = {
     description = "Secure chat without DNS or WebPKI";
     mainProgram = "ricochet-refresh";
