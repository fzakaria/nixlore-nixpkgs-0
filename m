From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sage: add missing dependency setuptools
Date: Mon, 17 Aug 2026 07:59:32 +0000
Message-ID: <553565.patch.ab7046381bbe@nixpkgs.nixlore.dev>
In-Reply-To: <553565@nixpkgs.nixlore.dev>
References: <553565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553565/commits/ab7046381bbe0bde47c4805cdc0b9edfdcef2c6a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sage/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/sa/sage/package.nix b/pkgs/by-name/sa/sage/package.nix
index c6712b741828..27103794432c 100644
--- a/pkgs/by-name/sa/sage/package.nix
+++ b/pkgs/by-name/sa/sage/package.nix
@@ -131,6 +131,10 @@ let
       rpy2
       sphinx
       pillow
+      # sage.misc.cython compiles code at runtime using setuptools and
+      # distutils (the latter provided by setuptools' shim on python >= 3.12).
+      # Not declared upstream: https://github.com/sagemath/sage/issues/33065
+      setuptools
     ]
     ++ extraPythonPackages python3.pkgs;
 
