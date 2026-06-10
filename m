From: "Bad3r" <github@unsigned.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] nemo-emblems: 6.6.0 -> 6.7.0
Date: Wed, 10 Jun 2026 19:53:09 +0000
Message-ID: <530499.patch.facc5c273fe8@nixpkgs.nixlore.dev>
In-Reply-To: <530499@nixpkgs.nixlore.dev>
References: <530499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530499/commits/facc5c273fe8c4a7f76727eeec7f0f890e91b8b4
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The linuxmint/nemo-extensions 6.7.0-unstable tag carries the nemo-emblems 6.7.0 release.

The shared source hash now points at that tag.

Validation:
- nix-build -A nemo -A nemo-with-extensions -A nemo-emblems -A nemo-fileroller \
  -A nemo-python -A nemo-preview -A nemo-seahorse --no-out-link
- git diff --check
---
 pkgs/by-name/ne/nemo-emblems/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/nemo-emblems/package.nix b/pkgs/by-name/ne/nemo-emblems/package.nix
index c734ca54a2cf..455115b9ce7d 100644
--- a/pkgs/by-name/ne/nemo-emblems/package.nix
+++ b/pkgs/by-name/ne/nemo-emblems/package.nix
@@ -7,15 +7,15 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "nemo-emblems";
-  version = "6.6.0";
+  version = "6.7.0";
   pyproject = true;
 
   # nixpkgs-update: no auto update
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "nemo-extensions";
-    rev = finalAttrs.version;
-    hash = "sha256-tXeMkaCYnWzg+6ng8Tyg4Ms1aUeE3xiEkQ3tKEX6Vv8=";
+    rev = "${finalAttrs.version}-unstable";
+    hash = "sha256-msmy//e15B6lYLfsqqUhPAYt/PK+c4k6piY7pw4eqkI=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/nemo-emblems";
