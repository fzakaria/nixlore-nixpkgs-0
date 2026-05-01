From: "Guilherme Fontes" <48162143+gui-wf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simple-completion-language-server: unstable-2025-07-29 -> unstable-2026-04-21
Date: Fri, 01 May 2026 23:16:39 +0000
Message-ID: <515657.patch.3f9a20d09bbc@nixpkgs.nixlore.dev>
In-Reply-To: <515657@nixpkgs.nixlore.dev>
References: <515657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515657/commits/3f9a20d09bbc5d338bb906685953adcf5aab6ef3
X-GitHub-Login: gui-wf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump to upstream commit f8319589 (2026-04-21).

Notable change included in this range: commit f8bcae87 (2026-02-27) adds an
explicit textEdit range to word completions, fixing a duplication bug in Helix
where accepting a hyphenated suggestion mid-word produced doubled prefixes
(e.g. typing `home-ma` and accepting `home-manager` would yield
`home-home-manager`). See upstream issue estin/simple-completion-language-server#200.
---
 .../si/simple-completion-language-server/package.nix      | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/si/simple-completion-language-server/package.nix b/pkgs/by-name/si/simple-completion-language-server/package.nix
index 763d3b4689e9..f2cd825097f3 100644
--- a/pkgs/by-name/si/simple-completion-language-server/package.nix
+++ b/pkgs/by-name/si/simple-completion-language-server/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage {
   pname = "simple-completion-language-server";
-  version = "0-unstable-2025-07-29";
+  version = "0-unstable-2026-04-21";
 
   src = fetchFromGitHub {
     owner = "estin";
     repo = "simple-completion-language-server";
-    rev = "cc57b08ebc68805266beacb512a453e16f86bf17";
-    hash = "sha256-TiVzgwsP1KZxTxW71eQyp1bkDnyTaMJdBYmkdvl1RX0=";
+    rev = "f8319589ab87b18f441627999f4a8316dd712234";
+    hash = "sha256-PKJVaj5et+afrMk7x/H/d/ygabjDALGKM3fr/16EKoQ=";
   };
 
-  cargoHash = "sha256-M+kjdT9X69kdZcBHC2ChR7WGgxtcUaU8woE2bqhu8IM=";
+  cargoHash = "sha256-RgRmbQVZK/4U37CO8AjNQOqR/SXvL1TQU03LX7LnqPY=";
 
   buildFeatures = lib.optional withCitation [ "citation" ];
 
