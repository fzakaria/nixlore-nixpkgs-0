From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pzip: drop
Date: Fri, 24 Jul 2026 01:13:55 +0000
Message-ID: <545086.patch.219598aadc19@nixpkgs.nixlore.dev>
In-Reply-To: <545086@nixpkgs.nixlore.dev>
References: <545086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545086/commits/219598aadc19775259ab7ea65f48d66706516c05
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pz/pzip/package.nix | 41 --------------------------------
 pkgs/top-level/aliases.nix       |  1 +
 2 files changed, 1 insertion(+), 41 deletions(-)
 delete mode 100644 pkgs/by-name/pz/pzip/package.nix

diff --git a/pkgs/by-name/pz/pzip/package.nix b/pkgs/by-name/pz/pzip/package.nix
deleted file mode 100644
index 0b62d8e430df..000000000000
--- a/pkgs/by-name/pz/pzip/package.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  unzip,
-}:
-
-buildGoModule (finalAttrs: {
-  pname = "pzip";
-  version = "0.2.0";
-
-  src = fetchFromGitHub {
-    owner = "ybirader";
-    repo = "pzip";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-bb2TSSyA7TwgoV53M/7WkNcTq8F0EjCA7ObHfnGL9l0=";
-  };
-
-  vendorHash = "sha256-MRZlv4eN1Qbu+QXr//YexTDYSK4pCXAPO7VvGqZhjho=";
-
-  nativeBuildInputs = [
-    unzip
-  ];
-
-  ldflags = [
-    "-s"
-    "-w"
-  ];
-
-  meta = {
-    description = "Fast concurrent zip archiver and extractor";
-    homepage = "https://github.com/ybirader/pzip";
-    changelog = "https://github.com/ybirader/pzip/releases/tag/${finalAttrs.src.rev}";
-    license = lib.licenses.asl20;
-    maintainers = [ ];
-    mainProgram = "pzip";
-    knownVulnerabilities = [
-      "Path traversal vulnerability, see https://github.com/ybirader/pzip/issues/15"
-    ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 9d55f467d73f..55676f5ae9fd 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1964,6 +1964,7 @@ mapAliases {
   pythonFull = throw "'pythonFull' previously pointed to Python 2; use `python3` instead"; # Converted to throw 2025-10-27
   pythonPackages = throw "`pythonPackages` previously pointed to Python 2; use `python3Packages` instead"; # Converted to throw 2025-10-27
   pywal = pywal16; # Added 2026-02-01
+  pzip = throw "`pzip` has been removed because it was unmaintained upstream and insecure."; # Added 2026-07-23
   q2pro = throw "'q2pro' has been removed as upstream repository was deleted and no direct active forks were available."; # Added 2025-12-27
   qcachegrind = throw "'qcachegrind' has been removed, as it depends on KDE Gear 5, which has reached EOL"; # Added 2025-08-20
   qes = throw "'qes' has been removed, as it has been merged into shkd"; # Added 2025-12-21
