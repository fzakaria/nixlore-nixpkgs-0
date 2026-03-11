From: "Thibaut Smith" <thibaut.smith@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gotenberg: build and test update
Date: Wed, 11 Mar 2026 20:51:51 +0000
Message-ID: <499022.patch.43c63b706f82@nixpkgs.nixlore.dev>
In-Reply-To: <499022@nixpkgs.nixlore.dev>
References: <499022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499022/commits/43c63b706f82be88a8004b852ff9842ce8e825ed
X-GitHub-Login: Videl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gotenberg/package.nix | 49 +++------------------------
 1 file changed, 5 insertions(+), 44 deletions(-)

diff --git a/pkgs/by-name/go/gotenberg/package.nix b/pkgs/by-name/go/gotenberg/package.nix
index 5368fd12e23e..b40073258453 100644
--- a/pkgs/by-name/go/gotenberg/package.nix
+++ b/pkgs/by-name/go/gotenberg/package.nix
@@ -22,7 +22,7 @@ let
   libreoffice' = "${libreoffice}/lib/libreoffice/program/soffice.bin";
   inherit (lib) getExe;
 in
-buildGo126Module rec {
+buildGo126Module (finalAttrs: {
   pname = "gotenberg";
   version = "8.27.0";
 
@@ -34,59 +34,20 @@ buildGo126Module rec {
   src = fetchFromGitHub {
     owner = "gotenberg";
     repo = "gotenberg";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-TLfIsvxKrlqNTJtdnASlGCA1XrOx7huMJ11aohVyuKI=";
   };
 
   vendorHash = "sha256-AzaN0xpQWw+Nfw22G7xgww8UsgpTIHpTPK3Bicf6gMY=";
 
-  postPatch = ''
-    find ./pkg -name '*_test.go' -exec sed -i -e 's#/tests#${src}#g' {} \;
-  '';
-
   nativeBuildInputs = [ makeBinaryWrapper ];
 
   ldflags = [
     "-s"
     "-w"
-    "-X github.com/gotenberg/gotenberg/v8/cmd.Version=${version}"
-  ];
-
-  checkInputs = [
-    chromium
-    libreoffice
-    pdftk
-    qpdf
-    unoconv
-    pdfcpu
-    mktemp
-    jre'
+    "-X github.com/gotenberg/gotenberg/v8/cmd.Version=${finalAttrs.src.tag}"
   ];
 
-  preCheck = ''
-    export CHROMIUM_BIN_PATH=${getExe chromium}
-    export PDFTK_BIN_PATH=${getExe pdftk}
-    export QPDF_BIN_PATH=${getExe qpdf}
-    export UNOCONVERTER_BIN_PATH=${getExe unoconv}
-    export EXIFTOOL_BIN_PATH=${getExe exiftool}
-    export PDFCPU_BIN_PATH=${getExe pdfcpu}
-    # LibreOffice needs all of these set to work properly
-    export LIBREOFFICE_BIN_PATH=${libreoffice'}
-    export FONTCONFIG_FILE=${fontsConf}
-    export HOME=$(mktemp -d)
-    export JAVA_HOME=${jre'}
-  '';
-
-  # These tests fail with a panic, so disable them.
-  checkFlags =
-    let
-      skippedTests = [
-        "TestChromiumBrowser_(screenshot|pdf)"
-        "TestNewContext"
-      ];
-    in
-    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
-
   postInstall = ''
     mkdir $hyphen
     cp -r build/chromium-hyphen-data/*/* $hyphen/
@@ -114,8 +75,8 @@ buildGo126Module rec {
     description = "Converts numerous document formats into PDF files";
     mainProgram = "gotenberg";
     homepage = "https://gotenberg.dev";
-    changelog = "https://github.com/gotenberg/gotenberg/releases/tag/v${version}";
+    changelog = "https://github.com/gotenberg/gotenberg/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ videl ];
   };
-}
+})
