From: "Justin Chen" <42143810+StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zsh-autosuggestions: modernize and use stdenvNoCC
Date: Thu, 22 Oct 2026 11:33:31 +0000
Message-ID: <577295.patch.c3261cf39779@nixpkgs.nixlore.dev>
In-Reply-To: <577295@nixpkgs.nixlore.dev>
References: <577295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577295/commits/c3261cf39779479f446ed4cb2462825ea27a68cc
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsh-autosuggestions/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/zs/zsh-autosuggestions/package.nix b/pkgs/by-name/zs/zsh-autosuggestions/package.nix
index 2fb9f90f48cf..3f4b5606915f 100644
--- a/pkgs/by-name/zs/zsh-autosuggestions/package.nix
+++ b/pkgs/by-name/zs/zsh-autosuggestions/package.nix
@@ -1,22 +1,23 @@
 {
   lib,
-  stdenv,
+  stdenvNoCC,
   fetchFromGitHub,
 }:
 
 # To make use of this derivation, use the `programs.zsh.autosuggestions.enable` option
 
-stdenv.mkDerivation (finalAttrs: {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "zsh-autosuggestions";
   version = "0.7.1";
 
   src = fetchFromGitHub {
     owner = "zsh-users";
     repo = "zsh-autosuggestions";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-vpTyYq9ZgfgdDsWzjxVAE7FZH4MALMNZIFyEOBLm5Qo=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-vpTyYq9ZgfgdDsWzjxVAE7FZH4MALMNZIFyEOBLm5Qo=";
   };
 
+  __structuredAttrs = true;
   strictDeps = true;
 
   installPhase = ''
