From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocrodjvu: fix build
Date: Fri, 09 Oct 2026 16:31:38 +0000
Message-ID: <572175.patch.18a59eeeac7b@nixpkgs.nixlore.dev>
In-Reply-To: <572175@nixpkgs.nixlore.dev>
References: <572175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572175/commits/18a59eeeac7b7e1ac78ed38886d7a0da25450b8f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/ocrodjvu/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/oc/ocrodjvu/package.nix b/pkgs/by-name/oc/ocrodjvu/package.nix
index 58736a4731a1..d5074c8813d5 100644
--- a/pkgs/by-name/oc/ocrodjvu/package.nix
+++ b/pkgs/by-name/oc/ocrodjvu/package.nix
@@ -2,6 +2,7 @@
   lib,
   python3Packages,
   fetchFromGitHub,
+  fetchpatch2,
   djvulibre,
   docbook-xsl-ns,
   glibcLocales,
@@ -30,6 +31,14 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-/TPo8YCE8JKKKBBeV12ilgTNDmuklwfy0TPI/7dBiOs=";
   };
 
+  patches = [
+    # Fix build for python 3.14, picked from the upstream development branch
+    (fetchpatch2 {
+      url = "https://github.com/FriedrichFroebel/ocrodjvu/commit/7be01651d688a10db8dd437149f3c5382199ed3a.patch?full_index=1";
+      hash = "sha256-mt0/L6QuX1nFHkk+aISwH8R2EkEAur55Xstr/Mbobqc=";
+    })
+  ];
+
   build-system = with python3Packages; [
     setuptools
   ];
