From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] octodns-providers.ovh: fix build
Date: Tue, 31 Mar 2026 02:32:08 +0000
Message-ID: <505165.patch.94954dc690b9@nixpkgs.nixlore.dev>
In-Reply-To: <505165@nixpkgs.nixlore.dev>
References: <505165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505165/commits/94954dc690b9aebf6caea1645f9d6207f7210d8a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/octodns/octodns-ovh/pull/65
---
 pkgs/by-name/oc/octodns/providers/ovh/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/oc/octodns/providers/ovh/package.nix b/pkgs/by-name/oc/octodns/providers/ovh/package.nix
index 225db07d061b..52f0ba19023d 100644
--- a/pkgs/by-name/oc/octodns/providers/ovh/package.nix
+++ b/pkgs/by-name/oc/octodns/providers/ovh/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   octodns,
   ovh,
   pytestCheckHook,
@@ -20,6 +21,15 @@ buildPythonPackage rec {
     hash = "sha256-XNwrne+NTriByEmP9JGGWcymDT42lryWtSEcuGdJiXU=";
   };
 
+  patches = [
+    # Fix SSHFP fingerprint type and length mismatches
+    (fetchpatch {
+      name = "octodns-ovh-pull-65.patch";
+      url = "https://github.com/octodns/octodns-ovh/commit/8a05d5daa89e2bfaf432a4679bd5c6c6771d348f.patch";
+      hash = "sha256-UXLPl1QCdSIjsZlf7jzVFEJ6Y5T1xIx0RI5AmPHrAcA=";
+    })
+  ];
+
   build-system = [
     setuptools
   ];
