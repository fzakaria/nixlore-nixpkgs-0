From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] ranger: move non-Python deps into the wrapper args
Date: Sat, 29 Nov 2025 11:31:01 +0000
Message-ID: <466236.patch.cb17493a016e@nixpkgs.nixlore.dev>
In-Reply-To: <466236@nixpkgs.nixlore.dev>
References: <466236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466236/commits/cb17493a016e6ceeca3b3725bd0349fecdd8ba69
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- dropped less, cuz it's already patched in preConfigure
- added coreutils and bash for `scope.sh` to work (can't patch or wrap
  the script itself, because Ranger both uses it internally and installs
  it in .config/ranger)
---
 pkgs/by-name/ra/ranger/package.nix | 31 +++++++++++++++++++++---------
 1 file changed, 22 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ra/ranger/package.nix b/pkgs/by-name/ra/ranger/package.nix
index 5ea3652ecda8..05f1efb584d6 100644
--- a/pkgs/by-name/ra/ranger/package.nix
+++ b/pkgs/by-name/ra/ranger/package.nix
@@ -3,6 +3,8 @@
   fetchFromGitHub,
   python3Packages,
   file,
+  coreutils,
+  bashNonInteractive,
   less,
   highlight,
   w3m,
@@ -32,15 +34,26 @@ python3Packages.buildPythonApplication {
     astroid
     pylint
   ];
-  propagatedBuildInputs = [
-    less
-    file
-  ]
-  ++ lib.optionals imagePreviewSupport [ python3Packages.pillow ]
-  ++ lib.optionals sixelPreviewSupport [ imagemagick ]
-  ++ lib.optionals neoVimSupport [ python3Packages.pynvim ]
-  ++ lib.optionals improvedEncodingDetection [ python3Packages.chardet ]
-  ++ lib.optionals rightToLeftTextSupport [ python3Packages.python-bidi ];
+  propagatedBuildInputs =
+    [ ]
+    ++ lib.optionals imagePreviewSupport [ python3Packages.pillow ]
+    ++ lib.optionals neoVimSupport [ python3Packages.pynvim ]
+    ++ lib.optionals improvedEncodingDetection [ python3Packages.chardet ]
+    ++ lib.optionals rightToLeftTextSupport [ python3Packages.python-bidi ];
+
+  makeWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath (
+      [
+        file
+        coreutils
+        bashNonInteractive
+      ]
+      ++ lib.optionals sixelPreviewSupport [ imagemagick ]
+    ))
+  ];
 
   preConfigure = ''
     ${lib.optionalString (highlight != null) ''
