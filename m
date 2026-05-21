From: "Tiago Ferreira" <me@tiferrei.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] markitdown: refactor dependencies
Date: Thu, 21 May 2026 23:46:10 +0000
Message-ID: <522839.patch.85b5648a1844@nixpkgs.nixlore.dev>
In-Reply-To: <522839@nixpkgs.nixlore.dev>
References: <522839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522839/commits/85b5648a1844bbe5a16069647d557cee367d8739
X-GitHub-Login: tiferrei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alpaca/package.nix            |  4 ++
 pkgs/by-name/co/convertx/package.nix          |  2 +-
 pkgs/by-name/ma/markitdown-mcp/package.nix    | 11 +--
 pkgs/by-name/sm/smbcrawler/package.nix        |  3 +-
 .../python-modules/markitdown/default.nix     | 69 ++++++++++++++-----
 5 files changed, 65 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/al/alpaca/package.nix b/pkgs/by-name/al/alpaca/package.nix
index db1e4ab9bca0..e9126882e83e 100644
--- a/pkgs/by-name/al/alpaca/package.nix
+++ b/pkgs/by-name/al/alpaca/package.nix
@@ -89,6 +89,10 @@ pythonPackages.buildPythonApplication rec {
       zstandard
       pythonPackages.ollama
     ]
+    ++ markitdown.optional-dependencies.pptx
+    ++ markitdown.optional-dependencies.docx
+    ++ markitdown.optional-dependencies.pdf
+    ++ markitdown.optional-dependencies.youtube-transcription
     ++ lib.concatAttrValues optional-dependencies;
 
   optional-dependencies = with pythonPackages; {
diff --git a/pkgs/by-name/co/convertx/package.nix b/pkgs/by-name/co/convertx/package.nix
index 49dd77cf384f..9cd0d2a7a1f1 100644
--- a/pkgs/by-name/co/convertx/package.nix
+++ b/pkgs/by-name/co/convertx/package.nix
@@ -125,7 +125,7 @@ stdenvNoCC.mkDerivation {
           pandoc
           perl5Packages.EmailOutlookMessage
           potrace
-          (python3.withPackages (ps: [ ps.markitdown ]))
+          (python3.withPackages (ps: [ ps.markitdown ] ++ ps.markitdown.optional-dependencies.all))
           resvg
           (texliveBasic.withPackages (ps: [
             ps.dvisvgm
diff --git a/pkgs/by-name/ma/markitdown-mcp/package.nix b/pkgs/by-name/ma/markitdown-mcp/package.nix
index d49ba08bed84..92d6e20473d4 100644
--- a/pkgs/by-name/ma/markitdown-mcp/package.nix
+++ b/pkgs/by-name/ma/markitdown-mcp/package.nix
@@ -27,10 +27,13 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "mcp"
   ];
 
-  dependencies = with python3Packages; [
-    markitdown
-    mcp
-  ];
+  dependencies =
+    with python3Packages;
+    [
+      markitdown
+      mcp
+    ]
+    ++ markitdown.optional-dependencies.all;
 
   pythonImportsCheck = [
     "markitdown_mcp"
diff --git a/pkgs/by-name/sm/smbcrawler/package.nix b/pkgs/by-name/sm/smbcrawler/package.nix
index d9e7cd96ee81..e5635b622304 100644
--- a/pkgs/by-name/sm/smbcrawler/package.nix
+++ b/pkgs/by-name/sm/smbcrawler/package.nix
@@ -36,7 +36,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   optional-dependencies = with python3.pkgs; {
     binary-conversion = [
       markitdown
-    ];
+    ]
+    ++ markitdown.optional-dependencies.all;
   };
 
   nativeCheckInputs = with python3.pkgs; [ pytestCheckHook ];
diff --git a/pkgs/development/python-modules/markitdown/default.nix b/pkgs/development/python-modules/markitdown/default.nix
index 8ed51e46c207..f38c53c2f113 100644
--- a/pkgs/development/python-modules/markitdown/default.nix
+++ b/pkgs/development/python-modules/markitdown/default.nix
@@ -60,27 +60,60 @@ buildPythonPackage (finalAttrs: {
     "mammoth"
     "youtube-transcript-api"
   ];
+
+  optional-dependencies = {
+    all = [
+      python-pptx
+      mammoth
+      pandas
+      openpyxl
+      xlrd
+      lxml
+      pdfminer-six
+      pdfplumber
+      olefile
+      pydub
+      speechrecognition
+      youtube-transcript-api
+      azure-ai-documentintelligence
+      azure-identity
+    ];
+    pptx = [ python-pptx ];
+    docx = [
+      mammoth
+      lxml
+    ];
+    xlsx = [
+      pandas
+      openpyxl
+    ];
+    xls = [
+      pandas
+      xlrd
+    ];
+    pdf = [
+      pdfminer-six
+      pdfplumber
+    ];
+    outlook = [ olefile ];
+    audio-transcription = [
+      pydub
+      speechrecognition
+    ];
+    youtube-transcription = [ youtube-transcript-api ];
+    az-doc-intel = [
+      azure-ai-documentintelligence
+      azure-identity
+    ];
+  };
+
   dependencies = [
-    azure-ai-documentintelligence
-    azure-identity
     beautifulsoup4
+    requests
+    markdownify
+    magika
     charset-normalizer
     defusedxml
-    lxml
-    magika
-    mammoth
-    markdownify
-    olefile
-    openpyxl
-    pandas
-    pdfminer-six
-    pdfplumber
-    pydub
-    python-pptx
-    requests
-    speechrecognition
-    xlrd
-    youtube-transcript-api
   ];
 
   # aarch64-linux fails cpuinfo test, because /sys/devices/system/cpu/ does not exist in the sandbox:
@@ -90,7 +123,7 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = lib.optionals isNotAarch64Linux [ "markitdown" ];
   doCheck = isNotAarch64Linux;
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [ pytestCheckHook ] ++ finalAttrs.passthru.optional-dependencies.all;
 
   disabledTests = [
     # Require network access
