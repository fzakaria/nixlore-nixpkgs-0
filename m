From: =?utf-8?q?Tom=C3=A1s_Rivera?= <tomas.riveral@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] python3Packages.shazamio: fix pythonRuntimeDepsCheckHook
Date: Wed, 12 Aug 2026 10:06:59 +0000
Message-ID: <551811.patch.a1d3b17f919d@nixpkgs.nixlore.dev>
In-Reply-To: <551811@nixpkgs.nixlore.dev>
References: <551811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551811/commits/a1d3b17f919df5fe205c3028324156a54b93de45
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/shazamio/default.nix        | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/development/python-modules/shazamio/default.nix b/pkgs/development/python-modules/shazamio/default.nix
index dcf893719faa..c64f8228d3cb 100644
--- a/pkgs/development/python-modules/shazamio/default.nix
+++ b/pkgs/development/python-modules/shazamio/default.nix
@@ -34,6 +34,11 @@ buildPythonPackage (finalAttrs: {
       url = "https://github.com/tomasriveral/ShazamIO/commit/23dd6f2b4195616cbfa5dd98339265e4e5959be6.patch";
       hash = "sha256-h7fVAiUJVJk/gItUsyUyDz2q9++UzRoga7NG/IL+MIY=";
     })
+    # renames all the occurances of dataclass-factory to adaptix
+    (fetchpatch {
+      url = "https://github.com/tomasriveral/ShazamIO/commit/cd448fd8736cc47841fc566b0007304189b95490.patch";
+      hash = "sha256-2qJM3kynMnZtNTPRXdpgqBv0qo88He61/Sc1a14fstM=";
+    })
   ];
 
   nativeBuildInputs = [
@@ -56,6 +61,19 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
   ];
 
+
+  /*
+  pythonRuntimeDepsCheckHook has a lot of false positives.
+  */
+  pythonRemoveDeps = [
+    "adaptix"
+    "aiofiles"
+    "aiohttp-retry"
+    "anyio"
+    "dataclass-factory"
+    "shazamio-core"
+  ];
+
   disabledTests = [
     # requires internet access
     "test_about_artist"
