From: "Edoardo Signorini" <mail@edoars.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sage: drop ipython 9.15 workaround
Date: Mon, 19 Oct 2026 11:36:36 +0000
Message-ID: <575965.patch.100221e19c16@nixpkgs.nixlore.dev>
In-Reply-To: <575965@nixpkgs.nixlore.dev>
References: <575965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575965/commits/100221e19c162a2c461c5579b46b9b3f069b0ec2
X-GitHub-Login: edoars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../patches/ipython-9_15-workaround.patch     | 24 -------------------
 pkgs/by-name/sa/sage/sage-src.nix             |  4 ----
 2 files changed, 28 deletions(-)
 delete mode 100644 pkgs/by-name/sa/sage/patches/ipython-9_15-workaround.patch

diff --git a/pkgs/by-name/sa/sage/patches/ipython-9_15-workaround.patch b/pkgs/by-name/sa/sage/patches/ipython-9_15-workaround.patch
deleted file mode 100644
index ada5974798f7..000000000000
--- a/pkgs/by-name/sa/sage/patches/ipython-9_15-workaround.patch
+++ /dev/null
@@ -1,24 +0,0 @@
-diff --git a/src/sage/doctest/test.py b/src/sage/doctest/test.py
-index 812f8167c12..38e553ad5bd 100644
---- a/src/sage/doctest/test.py
-+++ b/src/sage/doctest/test.py
-@@ -468,6 +468,7 @@ Test the ``--debug`` option::
-         s...: b = 5
-         s...: a + b
-         8
-+    ...
-     sage:
-     <BLANKLINE>
-     Returning to doctests...
-diff --git a/src/sage/tests/cmdline.py b/src/sage/tests/cmdline.py
-index 56fc16a205c..be2ae2a1b3d 100644
---- a/src/sage/tests/cmdline.py
-+++ b/src/sage/tests/cmdline.py
-@@ -327,6 +327,7 @@ be ignored. In Pdb, we run the ``help`` command::
-     **********************************************************************
-     Previously executed commands:
-         s...: assert True is False
-+    ...
-     sage:
-     <BLANKLINE>
-     Returning to doctests...
diff --git a/pkgs/by-name/sa/sage/sage-src.nix b/pkgs/by-name/sa/sage/sage-src.nix
index 36e7bf35da5f..b5c835f96a62 100644
--- a/pkgs/by-name/sa/sage/sage-src.nix
+++ b/pkgs/by-name/sa/sage/sage-src.nix
@@ -176,10 +176,6 @@ stdenv.mkDerivation (finalAttrs: {
       hash = "sha256-br8WpGWNsYTrZ1lSkaKqnDNusBQ1SDCStBNSiXrptME=";
     })
 
-    # work around https://github.com/ipython/ipython/issues/15207, which
-    # will likely be properly fixed in IPython 9.16.
-    ./patches/ipython-9_15-workaround.patch
-
     # work around https://github.com/scipy/scipy/issues/25471, which is
     # fixed as part of SciPy 1.18.1.
     ./patches/scipy-1_18-workaround.patch
