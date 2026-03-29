From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdf-quench: drop
Date: Sun, 29 Mar 2026 19:45:08 +0000
Message-ID: <504790.patch.a62e66d992f9@nixpkgs.nixlore.dev>
In-Reply-To: <504790@nixpkgs.nixlore.dev>
References: <504790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504790/commits/a62e66d992f9dd333c3d33532364bff46d874c5e
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pdf-quench has seen no upstream activity since November 2018 [1] and
depends on the vulnerable pypdf2 [2], which was merged back into pypdf
a while ago.

[1] https://github.com/linuxerwang/pdf-quench
[2] https://github.com/NixOS/nixpkgs/pull/504557
---
 pkgs/by-name/pd/pdf-quench/package.nix | 50 --------------------------
 pkgs/top-level/aliases.nix             |  1 +
 2 files changed, 1 insertion(+), 50 deletions(-)
 delete mode 100644 pkgs/by-name/pd/pdf-quench/package.nix

diff --git a/pkgs/by-name/pd/pdf-quench/package.nix b/pkgs/by-name/pd/pdf-quench/package.nix
deleted file mode 100644
index 77f7ff8a12da..000000000000
--- a/pkgs/by-name/pd/pdf-quench/package.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  pkgs,
-  python3,
-  wrapGAppsHook3,
-  gobject-introspection,
-}:
-
-python3.pkgs.buildPythonApplication {
-  pname = "pdf-quench";
-  version = "1.0.5";
-
-  src = fetchFromGitHub {
-    owner = "linuxerwang";
-    repo = "pdf-quench";
-    rev = "b72b3970b371026f9a7ebe6003581e8a63af98f6";
-    sha256 = "1rp9rlwr6rarcsxygv5x2c5psgwl6r69k0lsgribgyyla9cf2m7n";
-  };
-
-  nativeBuildInputs = [
-    wrapGAppsHook3
-    gobject-introspection
-  ];
-  buildInputs = with pkgs; [
-    gtk3
-    goocanvas_2
-    poppler_gi
-  ];
-  propagatedBuildInputs = with python3.pkgs; [
-    pygobject3
-    pypdf2
-  ];
-
-  pyproject = false;
-  doCheck = false;
-
-  installPhase = ''
-    install -D -T -m 755 src/pdf_quench.py $out/bin/pdf-quench
-  '';
-
-  meta = {
-    homepage = "https://github.com/linuxerwang/pdf-quench";
-    description = "Visual tool for cropping pdf files";
-    mainProgram = "pdf-quench";
-    platforms = lib.platforms.linux;
-    license = lib.licenses.gpl2;
-    maintainers = with lib.maintainers; [ flokli ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 5a5a9d5d5fb0..4f79b0f6e4ff 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1546,6 +1546,7 @@ mapAliases {
   pcsctools = throw "'pcsctools' has been renamed to/replaced by 'pcsc-tools'"; # Converted to throw 2025-10-27
   pdf2djvu = throw "pdf2djvu has been removed because it was broken and archived upstream"; # added 2025-12-06
   pdf4tcl = throw "'pdf4tcl' has been renamed to/replaced by 'tclPackages.pdf4tcl'"; # Converted to throw 2025-10-27
+  pdf-quench = throw "'pdf-quench' has been removed as it was unmaintained upstream and depended on the outdated and vulnerable pypdf2"; # Added 2026-03-29
   pdfslicer = throw "'pdfslicer' has been removed because it was broken and abandoned upstream"; # added 2026-03-26
   pds = warnAlias "'pds' has been renamed to 'bluesky-pds'" bluesky-pds; # Added 2025-08-20
   pdsadmin = warnAlias "'pdsadmin' has been renamed to 'bluesky-pdsadmin'" bluesky-pdsadmin; # Added 2025-08-20
