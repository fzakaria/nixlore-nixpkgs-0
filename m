From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] smarty3: drop
Date: Sat, 05 Dec 2026 14:51:02 +0000
Message-ID: <597954.patch.aba19eae788b@nixpkgs.nixlore.dev>
In-Reply-To: <597954@nixpkgs.nixlore.dev>
References: <597954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597954/commits/aba19eae788b21706f2e3f2b251e927b23dbee57
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/sm/smarty3/package.nix | 35 -----------------------------
 pkgs/top-level/aliases.nix          |  1 +
 2 files changed, 1 insertion(+), 35 deletions(-)
 delete mode 100644 pkgs/by-name/sm/smarty3/package.nix

diff --git a/pkgs/by-name/sm/smarty3/package.nix b/pkgs/by-name/sm/smarty3/package.nix
deleted file mode 100644
index 7a296ec7dc27..000000000000
--- a/pkgs/by-name/sm/smarty3/package.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "smarty3";
-  version = "3.1.48";
-
-  src = fetchFromGitHub {
-    owner = "smarty-php";
-    repo = "smarty";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-QGhccIJ7BZTWGF+n8rmB1RCVyJKID95NW6Yb2VvqqGQ=";
-  };
-
-  installPhase = ''
-    mkdir $out
-    cp -r libs/* $out
-  '';
-
-  meta = {
-    description = "Smarty 3 template engine";
-    longDescription = ''
-      Smarty is a template engine for PHP, facilitating the
-      separation of presentation (HTML/CSS) from application
-      logic. This implies that PHP code is application
-      logic, and is separated from the presentation.
-    '';
-    homepage = "https://www.smarty.net";
-    license = lib.licenses.lgpl21Plus;
-    maintainers = [ ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d00132f793ca..1e0b2019c444 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2590,6 +2590,7 @@ mapAliases {
   slrn = throw "'slrn' has been removed because it is unmaintained upstream and broken."; # Added 2025-06-11
   slurm-llnl = throw "'slurm-llnl' has been renamed to/replaced by 'slurm'"; # Converted to throw 2025-10-27
   smartgithg = throw "'smartgithg' has been renamed to/replaced by 'smartgit'"; # Converted to throw 2025-10-27
+  smarty3 = throw "'smarty3' has been removed as it was unmaintained and had no dependents"; # Added 2026-12-05
   smbnetfs = throw "'smbnetfs' has been removed as it was unmaintained. Consider migrating to gvfs"; # Added 2026-07-20
   smtube = throw "'smtube' has been removed as it depends on insecure&unmaintained qtwebkit"; # Added 2026-04-26
   snapcraft = throw "snapcraft was removed in Sep 25 following removal of LXD from nixpkgs"; # Added 2025-09-18
