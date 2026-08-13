From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pianotrans: drop
Date: Thu, 13 Aug 2026 08:09:20 +0000
Message-ID: <552202.patch.83e6090d1801@nixpkgs.nixlore.dev>
In-Reply-To: <552202@nixpkgs.nixlore.dev>
References: <552202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552202/commits/83e6090d1801915f1845f6faa994e5f00a3f9f00
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pianotrans/package.nix        | 43 -------------------
 .../rocm-modules/release-attrPaths.json       |  1 -
 pkgs/top-level/aliases.nix                    |  1 +
 3 files changed, 1 insertion(+), 44 deletions(-)
 delete mode 100644 pkgs/by-name/pi/pianotrans/package.nix

diff --git a/pkgs/by-name/pi/pianotrans/package.nix b/pkgs/by-name/pi/pianotrans/package.nix
deleted file mode 100644
index a52b8ca5cebb..000000000000
--- a/pkgs/by-name/pi/pianotrans/package.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  python3,
-  ffmpeg,
-}:
-
-python3.pkgs.buildPythonApplication (finalAttrs: {
-  pname = "pianotrans";
-  version = "1.0.1";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "azuwis";
-    repo = "pianotrans";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-gRbyUQmPtGvx5QKAyrmeJl0stp7hwLBWwjSbJajihdE=";
-  };
-
-  build-system = with python3.pkgs; [ setuptools ];
-
-  dependencies = with python3.pkgs; [
-    piano-transcription-inference
-    resampy
-    tkinter
-    torch
-  ];
-
-  # Project has no tests
-  doCheck = false;
-
-  makeWrapperArgs = [
-    ''--prefix PATH : "${lib.makeBinPath [ ffmpeg ]}"''
-  ];
-
-  meta = {
-    description = "Simple GUI for ByteDance's Piano Transcription with Pedals";
-    mainProgram = "pianotrans";
-    homepage = "https://github.com/azuwis/pianotrans";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ azuwis ];
-  };
-})
diff --git a/pkgs/development/rocm-modules/release-attrPaths.json b/pkgs/development/rocm-modules/release-attrPaths.json
index 5e1c5eb793d2..acd727bde632 100644
--- a/pkgs/development/rocm-modules/release-attrPaths.json
+++ b/pkgs/development/rocm-modules/release-attrPaths.json
@@ -181,7 +181,6 @@
     "peek",
     "petsc",
     "pfft",
-    "pianotrans",
     "piper-phonemize",
     "piper-tts",
     "pnetcdf",
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 79054c6798f2..aa1cf1b21744 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1941,6 +1941,7 @@ mapAliases {
   php81 = throw "php81 is EOL"; # Added 2025-10-04
   php81Extensions = throw "php81 is EOL"; # Added 2025-10-04
   php81Packages = throw "php81 is EOL"; # Added 2025-10-04
+  pianotrans = throw "'pianotrans' has been removed because its dependency 'piano-transcription-inference' was unmaintained"; # Added 2026-08-13
   picom-next = throw "'picom-next' has been renamed to/replaced by 'picom'"; # Converted to throw 2025-10-27
   pidgin-carbons = throw "'pidgin-carbons' has been renamed to/replaced by 'pidginPackages.pidgin-carbons'"; # Converted to throw 2025-10-27
   pidgin-indicator = throw "'pidgin-indicator' has been renamed to/replaced by 'pidginPackages.pidgin-indicator'"; # Converted to throw 2025-10-27
