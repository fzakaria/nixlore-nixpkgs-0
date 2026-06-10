From: "Bad3r" <github@unsigned.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] nemo: 6.6.4 -> 6.7.2
Date: Wed, 10 Jun 2026 19:53:08 +0000
Message-ID: <530499.patch.9f9f66bf5744@nixpkgs.nixlore.dev>
In-Reply-To: <530499@nixpkgs.nixlore.dev>
References: <530499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530499/commits/9f9f66bf5744b471c2d23d5408d16ed5e8338d20
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The linuxmint/nemo 6.7.2-unstable tag reports project version 6.7.2. The source hash now points at that tag.

Validation:
- nix-build -A nemo -A nemo-with-extensions -A nemo-emblems -A nemo-fileroller \
  -A nemo-python -A nemo-preview -A nemo-seahorse --no-out-link
- git diff --check
---
 pkgs/by-name/ne/nemo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/nemo/package.nix b/pkgs/by-name/ne/nemo/package.nix
index 8de810afe0fb..165a70221f41 100644
--- a/pkgs/by-name/ne/nemo/package.nix
+++ b/pkgs/by-name/ne/nemo/package.nix
@@ -37,13 +37,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "nemo";
-  version = "6.6.4";
+  version = "6.7.2";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "nemo";
-    rev = finalAttrs.version;
-    hash = "sha256-HYrpq22rWScdweDQQlrQbOShYFH4FjZWQKBnvKIsOAI=";
+    rev = "${finalAttrs.version}-unstable";
+    hash = "sha256-MkMbX3XCONHdE+WznUmHlP1HUFnaIHpoTIvVPQmV/vM=";
   };
 
   patches = [
