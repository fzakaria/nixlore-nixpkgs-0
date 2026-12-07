From: "VuiMuich" <vuimuich@quantentunnel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitfocus-companion: 5.1.3 -> 5.1.4
Date: Mon, 07 Dec 2026 16:37:59 +0000
Message-ID: <598823.patch.6d712343186a@nixpkgs.nixlore.dev>
In-Reply-To: <598823@nixpkgs.nixlore.dev>
References: <598823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598823/commits/6d712343186acfc7e26dfe155d26d01530e1a87e
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitfocus-companion/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/bi/bitfocus-companion/package.nix b/pkgs/by-name/bi/bitfocus-companion/package.nix
index 09f6c4a2f696..7f568a802ba2 100644
--- a/pkgs/by-name/bi/bitfocus-companion/package.nix
+++ b/pkgs/by-name/bi/bitfocus-companion/package.nix
@@ -40,7 +40,7 @@ in
 
 stdenv.mkDerivation rec {
   pname = "bitfocus-companion";
-  version = "5.1.3";
+  version = "5.1.4";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -49,14 +49,14 @@ stdenv.mkDerivation rec {
     owner = "bitfocus";
     repo = "companion";
     tag = "v${version}";
-    hash = "sha256-drg4hvKL2yB+kg4BjOo7yg38UgOE0gUupMee4PAQD2w=";
+    hash = "sha256-MOlSAO5A38UXSr9ZIUEBPhaZOBCGgs1PlAvi5S95eSs=";
   };
 
   passthru.updateScript = nix-update-script { };
 
   postPatch = ''
     # patch out git calls to generate version strings.
-    substituteInPlace tools/lib.mts --replace-fail "return await fcn()" "return \"v${version}\" as unknown as T"
+    substituteInPlace tools/lib.mts --replace-fail "return await fcn()" "return \"${version}\" as unknown as T"
 
     # remove yarn config options which require network access at install time
     printf "nodeLinker: node-modules\nenableScripts: false\n" > .yarnrc.yml
@@ -95,7 +95,7 @@ stdenv.mkDerivation rec {
 
   offlineCache = yarn-berry.fetchYarnBerryDeps {
     inherit src missingHashes;
-    hash = "sha256-tUSNx846Lc3Gjgd+mgUfWFmsYgbnrDtd2aW1d2VhcUk=";
+    hash = "sha256-XqplNcR/if+lsAJai9AGTMfcrvxH5AAAsAwbQP/Hqa8=";
   };
 
   env = {
