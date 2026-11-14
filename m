From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nest: 3.9 -> 3.10
Date: Sat, 14 Nov 2026 06:30:06 +0000
Message-ID: <587983.patch.b7d88fdd0a26@nixpkgs.nixlore.dev>
In-Reply-To: <587983@nixpkgs.nixlore.dev>
References: <587983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587983/commits/b7d88fdd0a26d23b7c70051182a700103bd036fd
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nest/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/nest/package.nix b/pkgs/by-name/ne/nest/package.nix
index a52b00f5c1ab..858b5179cfd0 100644
--- a/pkgs/by-name/ne/nest/package.nix
+++ b/pkgs/by-name/ne/nest/package.nix
@@ -10,6 +10,7 @@
   llvmPackages,
   mpi,
   nest,
+  nix-update-script,
   pkg-config,
   boost,
   python3,
@@ -20,7 +21,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nest";
-  version = "3.9";
+  version = "3.10";
 
   src = fetchFromGitHub {
     owner = "nest";
@@ -75,6 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.tests.version = testers.testVersion {
     package = nest;
     command = "nest --version";
+    updateScript = nix-update-script { };
   };
 
   meta = {
