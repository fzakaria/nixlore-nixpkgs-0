From: "Jan-Niklas Burfeind" <git@aiyionpri.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uradvd: 0-unstable-2025-08-16 -> r26-1e64364d
Date: Sun, 21 Sep 2025 13:29:15 +0000
Message-ID: <444964.patch.5ac4de37fba7@nixpkgs.nixlore.dev>
In-Reply-To: <444964@nixpkgs.nixlore.dev>
References: <444964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444964/commits/5ac4de37fba7014776c185fb2db769ac69949a96
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1a5ffd7a5521c3a6e4269caf285748523976a7ff)
---
 pkgs/by-name/ur/uradvd/package.nix | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ur/uradvd/package.nix b/pkgs/by-name/ur/uradvd/package.nix
index a1f22521d654..12d12905b3b6 100644
--- a/pkgs/by-name/ur/uradvd/package.nix
+++ b/pkgs/by-name/ur/uradvd/package.nix
@@ -2,19 +2,27 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  gitMinimal,
+  uradvd,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation {
   pname = "uradvd";
-  version = "0-unstable-2025-08-16";
+  version = "r26-1e64364d";
 
   src = fetchFromGitHub {
     owner = "freifunk-gluon";
     repo = "uradvd";
-    rev = "b37524dfb0292c425fd61f5bffb3101fb1979264";
-    hash = "sha256-PyOAt9dTFdHHF7OlHi9BBTjCN2Hmk8BsHkD2rV94ZDM=";
+    rev = "1e64364d323acb8c71285a6fb85d384334e7007d";
+    deepClone = true;
+    hash = "sha256-+MDhBuCPJ/dcKw4/z4PnXXGoNomIz/0QI32XfLR6fK0=";
   };
 
+  nativeBuildInputs = [
+    gitMinimal
+  ];
+
   installPhase = ''
     runHook preInstall
 
@@ -23,6 +31,12 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
   meta = {
     description = "Tiny IPv6 Router Advertisement Daemon";
     homepage = "https://github.com/freifunk-gluon/uradvd";
