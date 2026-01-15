From: =?utf-8?q?Ren=C3=A9_Neumann?= <necoro@necoro.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] popura: Drop package
Date: Thu, 15 Jan 2026 10:30:03 +0000
Message-ID: <480330.patch.0d9702ca96f2@nixpkgs.nixlore.dev>
In-Reply-To: <480330@nixpkgs.nixlore.dev>
References: <480330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480330/commits/0d9702ca96f253469d5148b0acd9f6fb15e2a362
X-GitHub-Login: Necoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package is abandoned upstream and only supports old Yggdrasil version.
---
 pkgs/by-name/po/popura/package.nix | 38 ------------------------------
 pkgs/top-level/aliases.nix         |  1 +
 2 files changed, 1 insertion(+), 38 deletions(-)
 delete mode 100644 pkgs/by-name/po/popura/package.nix

diff --git a/pkgs/by-name/po/popura/package.nix b/pkgs/by-name/po/popura/package.nix
deleted file mode 100644
index 8a16a6244949..000000000000
--- a/pkgs/by-name/po/popura/package.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-
-buildGoModule rec {
-  pname = "popura";
-  version = "0.4.6";
-
-  src = fetchFromGitHub {
-    owner = "popura-network";
-    repo = "popura";
-    rev = "v${version}";
-    hash = "sha256-iCu6/vD4vgn7aGdwK+OB8ib/QwUwoFuxDUs7vqbTZQc=";
-  };
-
-  vendorHash = "sha256-9lQC35yt1S2uch3qgwNfa/1FHy+Qi1D5Jo7DWNMgU9w=";
-
-  ldflags =
-    let
-      pkgSrc = "github.com/yggdrasil-network/yggdrasil-go/src/version";
-    in
-    [
-      "-s"
-      "-w"
-      "-X=${pkgSrc}.buildName=yggdrasil"
-      "-X=${pkgSrc}.buildVersion=${version}"
-    ];
-
-  meta = {
-    description = "Alternative Yggdrasil network client";
-    homepage = "https://github.com/popura-network/popura";
-    license = lib.licenses.lgpl3Only;
-    maintainers = [ ];
-    mainProgram = "yggdrasil";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 983b957f5d2c..9a2481a025d0 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1368,6 +1368,7 @@ mapAliases {
   polipo = throw "'polipo' has been removed as it is unmaintained upstream"; # Added 2025-05-18
   polypane = throw "'polypane' has been removed due to lack of maintenance in nixpkgs"; # Added 2025-06-25
   poppler_utils = throw "'poppler_utils' has been renamed to/replaced by 'poppler-utils'"; # Converted to throw 2025-10-27
+  popura = throw "'popura' is abandoned upstream and in nixpkgs and has been removed"; # Added 2026-01-15
   posterazor = throw "posterazor was removed due to numerous vulnerabilities in freeimage"; # Added 2025-10-23
   postgis = throw "'postgis' has been removed. Use 'postgresqlPackages.postgis' instead."; # Added 2025-07-19
   postgres-lsp = warnAlias "'postgres-lsp' has been renamed to 'postgres-language-server'" postgres-language-server; # Added 2025-10-28
