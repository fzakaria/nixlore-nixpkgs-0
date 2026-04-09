From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] sassc: use `tag` instead of `rev` in fetchFromGitHub
Date: Thu, 09 Apr 2026 16:40:13 +0000
Message-ID: <508358.patch.47b9eb876c0d@nixpkgs.nixlore.dev>
In-Reply-To: <508358@nixpkgs.nixlore.dev>
References: <508358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508358/commits/47b9eb876c0d8bc28531883b8a28973cd41da009
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This switches the source fetcher from `rev = version;` to `tag = version;`
and updates `sha256` → `hash` to match current conventions.

- Clarifies that we are fetching a Git tag, not a commit SHA
- Aligns with nixpkgs style guidelines for fetchFromGitHub
- No change in source or build output expected
---
 pkgs/by-name/sa/sassc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sa/sassc/package.nix b/pkgs/by-name/sa/sassc/package.nix
index ee72d5670534..e4be8978cf6d 100644
--- a/pkgs/by-name/sa/sassc/package.nix
+++ b/pkgs/by-name/sa/sassc/package.nix
@@ -13,8 +13,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "sass";
     repo = "sassc";
-    rev = finalAttrs.version;
-    sha256 = "sha256-jcs3+orRqKt9C3c2FTdeaj4H2rBP74lW3HF8CHSm7lQ=";
+    tag = finalAttrs.version;
+    hash = "sha256-jcs3+orRqKt9C3c2FTdeaj4H2rBP74lW3HF8CHSm7lQ=";
   };
 
   postPatch = ''
