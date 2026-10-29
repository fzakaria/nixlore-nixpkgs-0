From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] svg2pdf: drop
Date: Thu, 29 Oct 2026 04:45:59 +0000
Message-ID: <580382.patch.2ea9c2dc07c7@nixpkgs.nixlore.dev>
In-Reply-To: <580382@nixpkgs.nixlore.dev>
References: <580382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580382/commits/2ea9c2dc07c71b1114621feea15ddf5e233527f5
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/svg2pdf/package.nix | 37 -----------------------------
 pkgs/top-level/aliases.nix          |  1 +
 2 files changed, 1 insertion(+), 37 deletions(-)
 delete mode 100644 pkgs/by-name/sv/svg2pdf/package.nix

diff --git a/pkgs/by-name/sv/svg2pdf/package.nix b/pkgs/by-name/sv/svg2pdf/package.nix
deleted file mode 100644
index c4f0d1d00a92..000000000000
--- a/pkgs/by-name/sv/svg2pdf/package.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "svg2pdf";
-  version = "0.13.0";
-
-  src = fetchFromGitHub {
-    owner = "typst";
-    repo = "svg2pdf";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-A3lUX2q5D1Z5Q3sZOl2uvaOLTuLRdtJyR9tmfPkE7TI=";
-  };
-
-  cargoHash = "sha256-Fr4UC12WpJiIkLKcxk9D7AdBD+VSyS4NQVfqn/p6NqM=";
-
-  cargoBuildFlags = [
-    "-p=svg2pdf-cli"
-  ];
-
-  meta = {
-    description = "Convert SVG files to PDFs";
-    homepage = "https://github.com/typst/svg2pdf";
-    changelog = "https://github.com/typst/svg2pdf/releases/tag/${finalAttrs.src.rev}";
-    license = with lib.licenses; [
-      asl20
-      mit
-    ];
-    maintainers = with lib.maintainers; [
-      doronbehar
-    ];
-    mainProgram = "svg2pdf";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8e305356d650..7e7dceb5de03 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2595,6 +2595,7 @@ mapAliases {
   superTux = warnAlias "'superTux' has been renamed to 'supertux'" supertux; # Added 2026-02-12
   superTuxKart = warnAlias "'superTuxKart' has been renamed to 'supertuxkart'" supertuxkart; # Added 2026-02-12
   surge-XT = warnAlias "'surge-XT' has been renamed to 'surge-xt'" surge-xt; # Added 2026-02-12
+  svg2pdf = throw "'svg2pdf' has been removed as it was unmaintained upstream. Consider using python3Packages.svglib instead."; # Added 2026-10-29
   svnfs = throw "'svnfs' has been removed as it was unmaintained upstream"; # Added 2026-06-01
   svox = warnAlias "'svox' has been renamed to/replaced by 'picotts'" picotts; # Added 2026-03-04
   svt-av1-psy = warnAlias "'svt-av1-psy' has been replaced by 'svt-av1-psyex'" svt-av1-psyex; # Added 2026-01-10
