From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-workspace: fix build with system libgit2 and aws-lc
Date: Tue, 10 Nov 2026 00:33:58 +0000
Message-ID: <585807.patch.cd820a45fbf8@nixpkgs.nixlore.dev>
In-Reply-To: <585807@nixpkgs.nixlore.dev>
References: <585807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585807/commits/cd820a45fbf8f059db08201a4e31e2679172a3ee
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add libgit2 to buildInputs and aws-lc to checkInputs, now that
cargoSetupHook forces libgit2-sys and aws-lc-sys to use system libraries.
aws-lc-sys is only pulled in by dev-dependencies.
---
 pkgs/by-name/gi/git-workspace/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git-workspace/package.nix b/pkgs/by-name/gi/git-workspace/package.nix
index 2b3cada5341f..77473021c1ac 100644
--- a/pkgs/by-name/gi/git-workspace/package.nix
+++ b/pkgs/by-name/gi/git-workspace/package.nix
@@ -4,6 +4,8 @@
   rustPlatform,
   pkg-config,
   openssl,
+  libgit2,
+  aws-lc,
   nix-update-script,
 }:
 
@@ -22,7 +24,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [ openssl ];
+  buildInputs = [
+    libgit2
+    openssl
+  ];
+
+  checkInputs = [ aws-lc ];
 
   checkFlags = [
     # integration tests, need docker
