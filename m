From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] npins: fix forced system libraries
Date: Thu, 15 Oct 2026 21:29:03 +0000
Message-ID: <574616.patch.aa3447eaef4a@nixpkgs.nixlore.dev>
In-Reply-To: <574616@nixpkgs.nixlore.dev>
References: <574616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574616/commits/aa3447eaef4ac410784327ec4b479a52b75c1d0a
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/np/npins/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/np/npins/package.nix b/pkgs/by-name/np/npins/package.nix
index b6a91692924e..fbccc0729fdc 100644
--- a/pkgs/by-name/np/npins/package.nix
+++ b/pkgs/by-name/np/npins/package.nix
@@ -10,6 +10,8 @@
   nix-prefetch-git,
   nix-prefetch-docker,
   git, # for git ls-remote
+  pkg-config,
+  aws-lc,
 }:
 
 let
@@ -40,10 +42,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   nativeBuildInputs = [
+    pkg-config
     makeWrapper
     installShellFiles
   ];
 
+  buildInputs = [
+    aws-lc
+  ];
+
   # (Almost) all tests require internet
   doCheck = false;
 
