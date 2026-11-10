From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] knope: fix build with system aws-lc
Date: Tue, 10 Nov 2026 02:02:35 +0000
Message-ID: <585862.patch.c2a090c6992d@nixpkgs.nixlore.dev>
In-Reply-To: <585862@nixpkgs.nixlore.dev>
References: <585862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585862/commits/c2a090c6992dce8b3cd8392e34e67d8c7d2f6e7a
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kn/knope/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/kn/knope/package.nix b/pkgs/by-name/kn/knope/package.nix
index 989557ba437c..60cb98658b8c 100644
--- a/pkgs/by-name/kn/knope/package.nix
+++ b/pkgs/by-name/kn/knope/package.nix
@@ -1,4 +1,5 @@
 {
+  aws-lc,
   fetchFromGitHub,
   git,
   lib,
@@ -24,7 +25,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [ libgit2 ];
+  buildInputs = [
+    aws-lc
+    libgit2
+  ];
 
   env.LIBGIT2_NO_VENDOR = 1;
 
