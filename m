From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] weblate: patch CVE-2026-86035
Date: Wed, 30 Sep 2026 16:45:14 +0000
Message-ID: <568728.patch.1c805abe46a9@nixpkgs.nixlore.dev>
In-Reply-To: <568728@nixpkgs.nixlore.dev>
References: <568728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568728/commits/1c805abe46a94dcdce570a2435d185740e269406
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes https://github.com/NixOS/nixpkgs/issues/568570

Not-cherry-picked-because: Weblate on unstable is already too far off
---
 pkgs/by-name/we/weblate/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/we/weblate/package.nix b/pkgs/by-name/we/weblate/package.nix
index 7d7514eedcf1..2d1484c5919a 100644
--- a/pkgs/by-name/we/weblate/package.nix
+++ b/pkgs/by-name/we/weblate/package.nix
@@ -2,6 +2,7 @@
   lib,
   python3,
   fetchFromGitHub,
+  fetchpatch2,
   gettext,
   pango,
   harfbuzz,
@@ -65,6 +66,15 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-7dhEkU2sVIjMPPR/0U2sMFXG6bl8s5WDvw8MyZZhqNE=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      name = "CVE-2026-86035.patch";
+      url = "https://github.com/WeblateOrg/weblate/commit/f60a9759a6d851bd10ccdefe9b1b7f0cdb9e9bbd.patch";
+      hash = "sha256-MDzU6cp2SXQU+iS3/wxaPH01fbgRy1DXMMuLfpJn4y0=";
+      excludes = [ "docs/changes.rst" ];
+    })
+  ];
+
   postPatch = ''
     sed -i 's|/bin/true|true|g' weblate/addons/example_pre.py
 
