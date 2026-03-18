From: "aiwao" <233898056+aiwao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ghq: Use buildGo126Module
Date: Wed, 18 Mar 2026 16:01:08 +0000
Message-ID: <501059.patch.14a7e0199357@nixpkgs.nixlore.dev>
In-Reply-To: <501059@nixpkgs.nixlore.dev>
References: <501059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501059/commits/14a7e01993572a8f741d80353bd3678635972958
X-GitHub-Login: aiwao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghq/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gh/ghq/package.nix b/pkgs/by-name/gh/ghq/package.nix
index 91a3a5996071..b70cb048ff07 100644
--- a/pkgs/by-name/gh/ghq/package.nix
+++ b/pkgs/by-name/gh/ghq/package.nix
@@ -1,16 +1,15 @@
 {
   lib,
   stdenv,
-  buildGoModule,
+  buildGo126Module,
   fetchFromGitHub,
   installShellFiles,
   testers,
   nix-update-script,
   ghq,
-  go_1_26,
 }:
 
-buildGoModule.override { go = go_1_26; } (finalAttrs: {
+buildGo126Module (finalAttrs: {
   pname = "ghq";
   version = "1.9.4";
 
