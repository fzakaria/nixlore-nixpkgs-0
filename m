From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/17] hunspellDicts: mkDictFromLibreOffice to fixed-point helper
Date: Mon, 20 Oct 2025 18:39:00 +0000
Message-ID: <453947.patch.edc1f0bde1ba@nixpkgs.nixlore.dev>
In-Reply-To: <453947@nixpkgs.nixlore.dev>
References: <453947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453947/commits/edc1f0bde1ba5ebd61b9d366db7abb9449519114
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hunspell/dictionaries.nix | 73 +++++++++++++----------
 1 file changed, 43 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/hu/hunspell/dictionaries.nix b/pkgs/by-name/hu/hunspell/dictionaries.nix
index 0c6f70a5e924..a775939cf0c6 100644
--- a/pkgs/by-name/hu/hunspell/dictionaries.nix
+++ b/pkgs/by-name/hu/hunspell/dictionaries.nix
@@ -465,39 +465,52 @@ let
       };
   };
 
-  mkDictFromLibreOffice =
-    {
-      shortName,
-      shortDescription,
-      dictFileName,
-      license,
-      readmeFile ? "README_${dictFileName}.txt",
-      sourceRoot ? dictFileName,
-    }:
-    mkDict (finalAttrs: {
-      inherit dictFileName readmeFile;
-      pname = "hunspell-dict-${shortName}-libreoffice";
-      version = "6.3.0.4";
-
-      src = fetchFromGitHub {
-        owner = "LibreOffice";
-        repo = "dictionaries";
-        rev = "libreoffice-${finalAttrs.version}";
-        hash = "sha256-w/iD26CfTLCMnYPxN1awkN911WOG6qMTRZwdmx9Y5JM=";
-      };
+  mkDictFromLibreOffice = lib.extendMkDerivation {
+    constructDrv = mkDict;
 
-      buildPhase = ''
-        cp -a ${sourceRoot}/* .
-      '';
+    excludeDrvArgNames = [
+      "shortName"
+      "shortDescription"
+      "license"
+      "sourceRoot"
+    ];
 
-      meta = {
-        homepage = "https://wiki.documentfoundation.org/Development/Dictionaries";
-        description = "Hunspell dictionary for ${shortDescription} from LibreOffice";
-        license = license;
-        maintainers = with lib.maintainers; [ vlaci ];
-        platforms = lib.platforms.all;
+    extendDrvArgs =
+      finalAttrs:
+      {
+        shortName,
+        shortDescription,
+        dictFileName,
+        license,
+        readmeFile ? "README_${finalAttrs.dictFileName}.txt",
+        sourceRoot ? dictFileName,
+        ...
+      }@args:
+      {
+        inherit readmeFile;
+        pname = "hunspell-dict-${shortName}-libreoffice";
+        version = "6.3.0.4";
+
+        src = fetchFromGitHub {
+          owner = "LibreOffice";
+          repo = "dictionaries";
+          rev = "libreoffice-${finalAttrs.version}";
+          hash = "sha256-w/iD26CfTLCMnYPxN1awkN911WOG6qMTRZwdmx9Y5JM=";
+        };
+
+        buildPhase = ''
+          cp -a ${sourceRoot}/* .
+        '';
+
+        meta = {
+          inherit license;
+          homepage = "https://wiki.documentfoundation.org/Development/Dictionaries";
+          description = "Hunspell dictionary for ${shortDescription} from LibreOffice";
+          maintainers = with lib.maintainers; [ vlaci ];
+          platforms = lib.platforms.all;
+        };
       };
-    });
+  };
 
 in
 rec {
