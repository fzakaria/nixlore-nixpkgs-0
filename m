From: "AhmedAmrNabil" <ahmedamr24680@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ricochet-refresh: 3.0.39 -> 3.0.45; fix tor not found at runtime; use system fmt library
Date: Sat, 29 Aug 2026 01:50:03 +0000
Message-ID: <557579.patch.0213be971e85@nixpkgs.nixlore.dev>
In-Reply-To: <557579@nixpkgs.nixlore.dev>
References: <557579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557579/commits/0213be971e85ac4c9d16653dc43f67648e2d4124
X-GitHub-Login: AhmedAmrNabil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/ricochet-refresh/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ri/ricochet-refresh/package.nix b/pkgs/by-name/ri/ricochet-refresh/package.nix
index 83e05cccc2df..c0ff2a09d0ef 100644
--- a/pkgs/by-name/ri/ricochet-refresh/package.nix
+++ b/pkgs/by-name/ri/ricochet-refresh/package.nix
@@ -8,18 +8,20 @@
   protobuf_21,
   pkg-config,
   cmake,
+  tor,
+  fmt_9,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ricochet-refresh";
-  version = "3.0.39";
+  version = "3.0.45";
 
   src = fetchFromGitHub {
     owner = "blueprint-freespeech";
     repo = "ricochet-refresh";
     tag = "v${finalAttrs.version}-release";
     fetchSubmodules = true;
-    hash = "sha256-bKleUuR3dnvZETnMx7FSpVflPB8rcijMhJbuH/MuTWE=";
+    hash = "sha256-zfQF7DT+RSpD/uquknywaogq51i/lCXfmyDaKE9HjRk=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src";
@@ -35,6 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
       qtwayland
     ])
     ++ [
+      fmt_9
       openssl
       protobuf_21
     ];
@@ -53,7 +56,11 @@ stdenv.mkDerivation (finalAttrs: {
   # https://github.com/blueprint-freespeech/ricochet-refresh/blob/main/BUILDING.md
   cmakeFlags = [
     (lib.cmakeBool "RICOCHET_REFRESH_INSTALL_DESKTOP" true)
-    (lib.cmakeBool "USE_SUBMODULE_FMT" true)
+    (lib.cmakeBool "USE_SUBMODULE_FMT" false)
+  ];
+
+  qtWrapperArgs = [
+    "--prefix PATH : ${lib.makeBinPath [ tor ]}"
   ];
 
   meta = {
