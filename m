From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libreoffice: nixfmt
Date: Thu, 03 Sep 2026 09:46:47 +0000
Message-ID: <559472.patch.d79ca6e76cd2@nixpkgs.nixlore.dev>
In-Reply-To: <559472@nixpkgs.nixlore.dev>
References: <559472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559472/commits/d79ca6e76cd2b21b921239d7075ca13fe08459f6
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../office/libreoffice/default.nix            | 127 +++++++++---------
 1 file changed, 64 insertions(+), 63 deletions(-)

diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
index 601a4701135d..5f823ac48c05 100644
--- a/pkgs/applications/office/libreoffice/default.nix
+++ b/pkgs/applications/office/libreoffice/default.nix
@@ -376,69 +376,70 @@ stdenv.mkDerivation (finalAttrs: {
       ''
   );
 
-  patches = lib.optionals (variant != "collabora-coda") [
-    # Skip some broken tests:
-    # - tdf160386 does not fall back to a CJK font properly for some reason
-    # - the remaining tests have notes in the patches
-    # FIXME: get rid of this ASAP
-    ./skip-broken-tests.patch
-  ]
-  ++ [
-    (./skip-broken-tests- + variant + ".patch")
-  ]
-  ++ [
-    # Don't detect Qt paths from qmake, so our patched-in onese are used
-    ./dont-detect-qt-paths-from-qmake.patch
-  ]
-  ++ lib.optionals (variant != "stable" && variant != "collabora-coda") [
-    # Fix build with Poppler 26.01
-    (fetchpatch2 {
-      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/libreoffice-still/-/raw/25.8.7-2/fix_build_with_poppler_26.01.0.patch";
-      hash = "sha256-5JTTvJFIV5MG0Gz7y46wAr3q9tWdSVoZ9TJQlMJVqBc=";
-    })
-
-    # Fix build with Poppler 26.02
-    (fetchpatch2 {
-      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/libreoffice-still/-/raw/25.8.7-2/fix_build_with_poppler_26.02.0.patch";
-      hash = "sha256-IInhSoqTemDITB+AtkvVa9eGbodTbUGSpMMpC9N/mmg=";
-    })
-
-    # Fix build with Poppler 26.04
-    (fetchpatch2 {
-      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/libreoffice-still/-/raw/25.8.7-2/fix_build_with_poppler_26.04.0.patch";
-      hash = "sha256-I9owj/NTCTi6ISszuasH410NLlhunPn/Ig22tenu8tw=";
-    })
-    # Fix build with Poppler 26.05
-    (fetchpatch2 {
-      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/libreoffice-still/-/raw/25.8.7-2/fix_build_with_poppler_26.05.0.patch";
-      hash = "sha256-7wdiciTf/LrTk0MibBBYGliWRCvK1rtTGESgH7db1I4=";
-    })
-    # Fix build with Poppler 26.06
-    (fetchpatch2 {
-      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/libreoffice-still/-/raw/25.8.7-3/fix_build_with_poppler_26.06.0.patch";
-      hash = "sha256-j66IsrzaqQ55MRVzhlw25guuoDtxx1D4XeJsBhgWP2c=";
-    })
-  ]
-  ++ lib.optionals (variant != "collabora" && variant != "collabora-coda") [
-    # Revert part of https://github.com/LibreOffice/core/commit/6f60670877208612b5ea320b3677480ef6508abb that broke zlib linking
-    ./readd-explicit-zlib-link.patch
-  ]
-  ++ lib.optionals (variant == "collabora") [
-    # Backport patch to fix build with Poppler 25.09
-    (fetchpatch2 {
-      url = "https://github.com/LibreOffice/core/commit/7848e02819c007026952a3fdc9da0961333dc079.patch";
-      includes = [ "sdext/*" ];
-      hash = "sha256-Nw6GFmkFy13w/ktCxw5s7SHL34auP1BQ9JvQnQ65aVU=";
-    })
-
-    # Fix build with Poppler 25.10
-    (fetchpatch2 {
-      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/libreoffice-still/-/raw/f5241554e4a0f6fd95ac4e5cc398a30243407e6a/fix_build_with_poppler_25.10.patch";
-      hash = "sha256-lbPOkc1HeT5Qsp6XfVyVJtmvSL68qTrmbd3q9lvKSu8=";
-    })
-
-    ./fix-unpack-collabora.patch
-  ];
+  patches =
+    lib.optionals (variant != "collabora-coda") [
+      # Skip some broken tests:
+      # - tdf160386 does not fall back to a CJK font properly for some reason
+      # - the remaining tests have notes in the patches
+      # FIXME: get rid of this ASAP
+      ./skip-broken-tests.patch
+    ]
+    ++ [
+      (./skip-broken-tests- + variant + ".patch")
+    ]
+    ++ [
+      # Don't detect Qt paths from qmake, so our patched-in onese are used
+      ./dont-detect-qt-paths-from-qmake.patch
+    ]
+    ++ lib.optionals (variant != "stable" && variant != "collabora-coda") [
+      # Fix build with Poppler 26.01
+      (fetchpatch2 {
+        url = "https://gitlab.archlinux.org/archlinux/packaging/packages/libreoffice-still/-/raw/25.8.7-2/fix_build_with_poppler_26.01.0.patch";
+        hash = "sha256-5JTTvJFIV5MG0Gz7y46wAr3q9tWdSVoZ9TJQlMJVqBc=";
+      })
+
+      # Fix build with Poppler 26.02
+      (fetchpatch2 {
+        url = "https://gitlab.archlinux.org/archlinux/packaging/packages/libreoffice-still/-/raw/25.8.7-2/fix_build_with_poppler_26.02.0.patch";
+        hash = "sha256-IInhSoqTemDITB+AtkvVa9eGbodTbUGSpMMpC9N/mmg=";
+      })
+
+      # Fix build with Poppler 26.04
+      (fetchpatch2 {
+        url = "https://gitlab.archlinux.org/archlinux/packaging/packages/libreoffice-still/-/raw/25.8.7-2/fix_build_with_poppler_26.04.0.patch";
+        hash = "sha256-I9owj/NTCTi6ISszuasH410NLlhunPn/Ig22tenu8tw=";
+      })
+      # Fix build with Poppler 26.05
+      (fetchpatch2 {
+        url = "https://gitlab.archlinux.org/archlinux/packaging/packages/libreoffice-still/-/raw/25.8.7-2/fix_build_with_poppler_26.05.0.patch";
+        hash = "sha256-7wdiciTf/LrTk0MibBBYGliWRCvK1rtTGESgH7db1I4=";
+      })
+      # Fix build with Poppler 26.06
+      (fetchpatch2 {
+        url = "https://gitlab.archlinux.org/archlinux/packaging/packages/libreoffice-still/-/raw/25.8.7-3/fix_build_with_poppler_26.06.0.patch";
+        hash = "sha256-j66IsrzaqQ55MRVzhlw25guuoDtxx1D4XeJsBhgWP2c=";
+      })
+    ]
+    ++ lib.optionals (variant != "collabora" && variant != "collabora-coda") [
+      # Revert part of https://github.com/LibreOffice/core/commit/6f60670877208612b5ea320b3677480ef6508abb that broke zlib linking
+      ./readd-explicit-zlib-link.patch
+    ]
+    ++ lib.optionals (variant == "collabora") [
+      # Backport patch to fix build with Poppler 25.09
+      (fetchpatch2 {
+        url = "https://github.com/LibreOffice/core/commit/7848e02819c007026952a3fdc9da0961333dc079.patch";
+        includes = [ "sdext/*" ];
+        hash = "sha256-Nw6GFmkFy13w/ktCxw5s7SHL34auP1BQ9JvQnQ65aVU=";
+      })
+
+      # Fix build with Poppler 25.10
+      (fetchpatch2 {
+        url = "https://gitlab.archlinux.org/archlinux/packaging/packages/libreoffice-still/-/raw/f5241554e4a0f6fd95ac4e5cc398a30243407e6a/fix_build_with_poppler_25.10.patch";
+        hash = "sha256-lbPOkc1HeT5Qsp6XfVyVJtmvSL68qTrmbd3q9lvKSu8=";
+      })
+
+      ./fix-unpack-collabora.patch
+    ];
 
   postPatch = ''
     # configure checks for header 'gpgme++/gpgmepp_version.h',
