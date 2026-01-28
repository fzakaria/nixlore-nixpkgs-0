From: "Bill Thiede" <git@xinu.tv>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] camset: patch to work with numpy >=2.3
Date: Wed, 28 Jan 2026 18:12:13 +0000
Message-ID: <484806.patch.0665abad8b03@nixpkgs.nixlore.dev>
In-Reply-To: <484806@nixpkgs.nixlore.dev>
References: <484806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484806/commits/0665abad8b03d0b18708ccd433a70b5fa74a57b3
X-GitHub-Login: wathiede
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addresses runtime error:

Unable to detect what device /dev/media0 is, exiting.
Traceback (most recent call last):
  File "/nix/store/vwv84rg90w91dwbim8bajz37rlvwwisf-camset-0-unstable-2023-05-20/lib/python3.13/site-packages/camset/cam_window.py", line 71, in show_frame
    pixbuf = GdkPixbuf.Pixbuf.new_from_data(frame.tostring(),
                                            ^^^^^^^^^^^^^^
AttributeError: 'numpy.ndarray' object has no attribute 'tostring'
---
 pkgs/by-name/ca/camset/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ca/camset/package.nix b/pkgs/by-name/ca/camset/package.nix
index 77c6f4ee168e..4aefbac95707 100644
--- a/pkgs/by-name/ca/camset/package.nix
+++ b/pkgs/by-name/ca/camset/package.nix
@@ -7,6 +7,7 @@
   v4l-utils,
   wrapGAppsHook3,
   lib,
+  fetchpatch,
 }:
 
 python3Packages.buildPythonApplication {
@@ -20,6 +21,14 @@ python3Packages.buildPythonApplication {
     rev = "b813ba9b1d29f2d46fad268df67bf3615a324f3e";
     hash = "sha256-vTF3MJQi9fZZDlbEj5800H22GGWOte3+KZCpSnsSTaQ=";
   };
+  patches = [
+    # remove when https://github.com/azeam/camset/pull/30 merged
+    (fetchpatch {
+      url = "https://github.com/azeam/camset/commit/61e500c661cc6f2d5095a380be719c10c0f77c61.patch";
+      name = "fix-numpy-2.3";
+      hash = "sha256-FEoxwJSAV/pxtMkCuzdRLjrdbsp7ZNXiMlBtEAK9IJs=";
+    })
+  ];
 
   build-system = with python3Packages; [ setuptools ];
 
