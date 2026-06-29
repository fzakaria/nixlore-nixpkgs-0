From: =?utf-8?q?Motiejus_Jak=C5=A1tys?= <mjakstys@paloaltonetworks.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] undocker: fix upstream URLs
Date: Mon, 29 Jun 2026 11:50:06 +0000
Message-ID: <536629.patch.6dd056ed34c2@nixpkgs.nixlore.dev>
In-Reply-To: <536629@nixpkgs.nixlore.dev>
References: <536629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536629/commits/6dd056ed34c247abadabae5369d42b0ae8411f70
X-GitHub-Login: motiejus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have moved from `gitea` to `stagit`, paths have changed. Converting
`fetchFromGitea` to `fetchgit`.
---
 pkgs/by-name/un/undocker/package.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/un/undocker/package.nix b/pkgs/by-name/un/undocker/package.nix
index 133a969d21c8..f89745d4410a 100644
--- a/pkgs/by-name/un/undocker/package.nix
+++ b/pkgs/by-name/un/undocker/package.nix
@@ -1,18 +1,15 @@
 {
   lib,
   buildGoModule,
-  fetchFromGitea,
+  fetchgit,
   gnumake,
 }:
 let
   version = "1.2.3";
-  hash = "sha256-hyP85pYtXxucAliilUt9Y2qnrfPeSjeGsYEFJndJWyA=";
-  src = fetchFromGitea {
-    domain = "git.jakstys.lt";
-    owner = "motiejus";
-    repo = "undocker";
+  src = fetchgit {
+    url = "https://git.jakstys.lt/motiejus/undocker.git";
     rev = "v${version}";
-    hash = hash;
+    hash = "sha256-hyP85pYtXxucAliilUt9Y2qnrfPeSjeGsYEFJndJWyA=";
   };
 in
 buildGoModule {
@@ -21,7 +18,7 @@ buildGoModule {
 
   nativeBuildInputs = [ gnumake ];
 
-  buildPhase = "make VSN=v${version} VSNHASH=${hash} undocker";
+  buildPhase = "make VSN=v${version} VSNHASH=${src.rev} undocker";
 
   installPhase = "install -D undocker $out/bin/undocker";
 
