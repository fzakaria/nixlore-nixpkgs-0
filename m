From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pydicom: enable on darwin
Date: Thu, 15 Jan 2026 08:37:50 +0000
Message-ID: <480291.patch.7a6e1c1b2b30@nixpkgs.nixlore.dev>
In-Reply-To: <480291@nixpkgs.nixlore.dev>
References: <480291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480291/commits/7a6e1c1b2b3059790923104d2cccf335d56a44a5
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydicom/default.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/development/python-modules/pydicom/default.nix b/pkgs/development/python-modules/pydicom/default.nix
index 0d8e5cd4fae0..933f58295a9c 100644
--- a/pkgs/development/python-modules/pydicom/default.nix
+++ b/pkgs/development/python-modules/pydicom/default.nix
@@ -108,13 +108,5 @@ buildPythonPackage (finalAttrs: {
     changelog = "https://github.com/pydicom/pydicom/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ bcdarwin ];
-    badPlatforms = [
-      # > 200 tests are failing with errors like:
-      # AttributeError: 'FileDataset' object has no attribute 'BitsStored'
-      # AttributeError: 'FileDataset' object has no attribute 'Rows'
-      # AttributeError: The dataset has no 'Pixel Data', 'Float Pixel Data' or 'Double Float Pixel Data' element, no pixel data to decode
-      # pydicom.errors.InvalidDicomError: File is missing DICOM File Meta Information header or the 'DICM' prefix is missing from the header.
-      lib.systems.inspect.patterns.isDarwin
-    ];
   };
 })
