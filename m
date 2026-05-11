From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pillow-heif: patch CVE-2026-28231
Date: Mon, 11 May 2026 02:46:36 +0000
Message-ID: <518910.patch.ab4a4faa6bfb@nixpkgs.nixlore.dev>
In-Reply-To: <518910@nixpkgs.nixlore.dev>
References: <518910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518910/commits/ab4a4faa6bfbb831be46fce8320e5680420b0f0a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/bigcat88/pillow_heif/security/advisories/GHSA-5gjj-6r7v-ph3x
---
 pkgs/development/python-modules/pillow-heif/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/pillow-heif/default.nix b/pkgs/development/python-modules/pillow-heif/default.nix
index e3f98b181195..95e7da0525a2 100644
--- a/pkgs/development/python-modules/pillow-heif/default.nix
+++ b/pkgs/development/python-modules/pillow-heif/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
 
   # build-system
   cmake,
@@ -37,6 +38,14 @@ buildPythonPackage rec {
     hash = "sha256-CY//orCEKBfgHF7lTTSMenDsvf9NOQo8iiQS3p9NMH8=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2026-28231.patch";
+      url = "https://github.com/bigcat88/pillow_heif/commit/8305a15d3780c533b762578cbe987d27a2c59c7a.patch";
+      hash = "sha256-BHYmAyFV2TGFJmIgan3vyBElvsjLFR1WOEmMmewz2s4=";
+    })
+  ];
+
   postPatch = ''
     sed -i '/addopts/d' pyproject.toml
     substituteInPlace setup.py \
