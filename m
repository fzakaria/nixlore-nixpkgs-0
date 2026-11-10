From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rover: fix build with system libgit2
Date: Tue, 10 Nov 2026 23:49:12 +0000
Message-ID: <586478.patch.8665af86d1f5@nixpkgs.nixlore.dev>
In-Reply-To: <586478@nixpkgs.nixlore.dev>
References: <586478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586478/commits/8665af86d1f5dc3240085e097f269fbc4d2b21b4
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rover/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ro/rover/package.nix b/pkgs/by-name/ro/rover/package.nix
index 700f24099162..3855411406c5 100644
--- a/pkgs/by-name/ro/rover/package.nix
+++ b/pkgs/by-name/ro/rover/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  libgit2,
   fetchFromGitHub,
   pkg-config,
   rustPlatform,
@@ -21,6 +22,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoHash = "sha256-nMb0kwtzYmfOB+Ub8vXK39wp3vAe5HNFb9k579We26c=";
 
   buildInputs = [
+    libgit2
     openssl
   ];
 
