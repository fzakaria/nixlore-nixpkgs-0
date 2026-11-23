From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pymupdf: fix build for swig 4.5
Date: Mon, 23 Nov 2026 20:09:32 +0000
Message-ID: <592243.patch.c5cd7e01ce59@nixpkgs.nixlore.dev>
In-Reply-To: <592243@nixpkgs.nixlore.dev>
References: <592243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592243/commits/c5cd7e01ce59dbaa5cd540fc1431d779cc6b435b
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymupdf/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/pymupdf/default.nix b/pkgs/development/python-modules/pymupdf/default.nix
index 2ee6f40a5dd7..f07bbfbec260 100644
--- a/pkgs/development/python-modules/pymupdf/default.nix
+++ b/pkgs/development/python-modules/pymupdf/default.nix
@@ -68,6 +68,12 @@ buildPythonPackage (finalAttrs: {
       url = "https://github.com/pymupdf/PyMuPDF/commit/b2c8f3a859fed35c379a44df566f770dc3e18605.patch";
       hash = "sha256-YW1UtGhDJh69YKPCtZS7MqsisbltEKZeGMFU3RUQVHw=";
     })
+    # SWIG 4.5 dropped Py2 compatibility macros; pymupdf patched its code accordingly
+    (fetchpatch {
+      name = "swig-4.5-compat.patch";
+      url = "https://github.com/pymupdf/PyMuPDF/commit/d2ddf9032d61f8344cd06ab2c4bb077771047e22.patch";
+      hash = "sha256-O3Si7is6gtGs0d/K8P0VrnZzWBGaC/7xKSm7ag1N6AY=";
+    })
   ];
 
   # swig is not wrapped as Python package
