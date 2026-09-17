From: "Abinash Senapati" <abinashsena@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] graft: format flags and set __structuredAttrs
Date: Thu, 17 Sep 2026 11:37:05 +0000
Message-ID: <564184.patch.9c332b60e6e9@nixpkgs.nixlore.dev>
In-Reply-To: <564184@nixpkgs.nixlore.dev>
References: <564184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564184/commits/9c332b60e6e96595df9dc802462cbc361f238af3
X-GitHub-Login: techievena
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes treefmt and nixpkgs-vet (NPV-166).

Signed-off-by: Abinash Senapati <abinashsena@gmail.com>
---
 pkgs/by-name/gr/graft/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gr/graft/package.nix b/pkgs/by-name/gr/graft/package.nix
index 3a45f4b9c578..b492e051bb25 100644
--- a/pkgs/by-name/gr/graft/package.nix
+++ b/pkgs/by-name/gr/graft/package.nix
@@ -11,6 +11,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "graft";
   version = "0.2.2";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "eonik-ai";
     repo = "graft";
@@ -19,7 +21,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   cargoLock.lockFile = ./Cargo.lock;
-  cargoBuildFlags = [ "--bin" "graft" ];
+  cargoBuildFlags = [
+    "--bin"
+    "graft"
+  ];
   doCheck = false;
 
   nativeBuildInputs = [
