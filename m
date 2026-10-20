From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cacert: 3.126 -> 3.131.1
Date: Tue, 20 Oct 2026 11:12:14 +0000
Message-ID: <576347.patch.f903b8803795@nixpkgs.nixlore.dev>
In-Reply-To: <576347@nixpkgs.nixlore.dev>
References: <576347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576347/commits/f903b88037954e42a165c27b686201c2f242ae28
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mozilla/nss/blob/master/doc/src/releases/nss_3_131_1.md
---
 nixos/modules/security/ca.nix      | 5 -----
 pkgs/by-name/ca/cacert/package.nix | 4 ++--
 2 files changed, 2 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/security/ca.nix b/nixos/modules/security/ca.nix
index 7b527495b839..1741e30c7e86 100644
--- a/nixos/modules/security/ca.nix
+++ b/nixos/modules/security/ca.nix
@@ -11,11 +11,6 @@ let
     blacklist = cfg.caCertificateBlacklist ++ [
       # CVE-2026-111943
       "Comodo AAA Services root"
-      # https://hg-edge.mozilla.org/projects/nss/rev/26d38a0c3fb81e7fb2acedbaf4c42dd21dce0517
-      "emSign ECC Root CA - G3"
-      # https://hg-edge.mozilla.org/projects/nss/rev/8159223c48ceeb1273a1915bca95a517294ab0e0
-      "emSign Root CA - C1"
-      "emSign ECC Root CA - C3"
     ];
     extraCertificateFiles = cfg.certificateFiles;
     extraCertificateStrings = cfg.certificates;
diff --git a/pkgs/by-name/ca/cacert/package.nix b/pkgs/by-name/ca/cacert/package.nix
index 9ee779721bf0..0c5f16b2ab7a 100644
--- a/pkgs/by-name/ca/cacert/package.nix
+++ b/pkgs/by-name/ca/cacert/package.nix
@@ -20,7 +20,7 @@ let
     lib.concatStringsSep "\n\n" extraCertificateStrings
   );
 
-  version = "3.126";
+  version = "3.131.1";
   meta = {
     homepage = "https://firefox-source-docs.mozilla.org/security/nss/runbooks/rootstore.html#root-store-consumers";
     description = "Bundle of X.509 certificates of public Certificate Authorities (CA)";
@@ -52,7 +52,7 @@ stdenv.mkDerivation {
         "https://hg-edge.mozilla.org/projects/nss/raw-file/${tag}/${file}"
         "https://raw.githubusercontent.com/nss-dev/nss/refs/tags/${tag}/${file}"
       ];
-    hash = "sha256-gbfyV2MzouNg5nP5Etewt6dl2DbHMQA+NIpGysXTcZg=";
+    hash = "sha256-PsK00kDcEsdH6vRQBh24SvdXxIO72jAvninOtdcL5RA=";
   };
 
   unpackPhase = ''
