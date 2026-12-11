From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] findbugs: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:08:33 +0000
Message-ID: <600690.patch.ac44885fbe8c@nixpkgs.nixlore.dev>
In-Reply-To: <600690@nixpkgs.nixlore.dev>
References: <600690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600690/commits/ac44885fbe8c60eafbc305ec4abd368d1d19617a
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/findbugs/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/fi/findbugs/package.nix b/pkgs/by-name/fi/findbugs/package.nix
index c07d7d094bd8..5aae3c39c7c2 100644
--- a/pkgs/by-name/fi/findbugs/package.nix
+++ b/pkgs/by-name/fi/findbugs/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  bashNonInteractive,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -13,6 +14,12 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "06b46fz4nid7qvm36r66zw01fr87y4jyz21ixw27b8hkqah0s3p8";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Shebangs of the scripts in libexec/findbugs/bin
+  buildInputs = [ bashNonInteractive ];
+
   buildPhase = ''
     substituteInPlace bin/findbugs --replace /bin/pwd pwd
   '';
