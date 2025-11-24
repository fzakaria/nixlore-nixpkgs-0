From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] coc-pyright: 1.1.371 -> 0-unstable-2025-11-01
Date: Mon, 24 Nov 2025 23:34:14 +0000
Message-ID: <464741.patch.ad55d29a7e3c@nixpkgs.nixlore.dev>
In-Reply-To: <464741@nixpkgs.nixlore.dev>
References: <464741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464741/commits/ad55d29a7e3ce3384b6831e5f88f61b1e5f6ccbc
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to latest commit and add updateScript
---
 pkgs/by-name/co/coc-pyright/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/coc-pyright/package.nix b/pkgs/by-name/co/coc-pyright/package.nix
index 34bcf59b756d..746a59a2b969 100644
--- a/pkgs/by-name/co/coc-pyright/package.nix
+++ b/pkgs/by-name/co/coc-pyright/package.nix
@@ -2,21 +2,24 @@
   lib,
   buildNpmPackage,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
 buildNpmPackage {
   pname = "coc-pyright";
-  version = "1.1.371";
+  version = "0-unstable-2025-11-01";
 
   src = fetchFromGitHub {
     owner = "fannheyward";
     repo = "coc-pyright";
     # No tagged releases, this commit corresponds to the latest release of the package.
-    rev = "d4cfda2f530622962a2a6e3ac1ddb2ad83ea2387";
-    hash = "sha256-oNixIW63DhPn2LYJ5t/R4xcReZR3W6nqqFBnCUmo/Wo=";
+    rev = "9ac99c71ea92810b532283b690f6771601c74ff2";
+    hash = "sha256-nADl29GiApBZMKW0yQ9QVWBiduaGNXO8Cm4XxZmNfMQ=";
   };
 
-  npmDepsHash = "sha256-cTAt02RdQbKurP6H/JWwVp+VpoIysbFt9le9R69+DL4=";
+  npmDepsHash = "sha256-+9bf/3b8vZZgkiC2DA15js9X5PFHzK9dltTA9XJt+GE=";
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
 
   meta = {
     description = "Pyright extension for coc.nvim";
