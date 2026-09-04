From: "Johan Herland" <johan@herland.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.nilearn: allow scikit-learn 1.9.0
Date: Fri, 04 Sep 2026 15:24:12 +0000
Message-ID: <559933.patch.9ee3a0fe1f4b@nixpkgs.nixlore.dev>
In-Reply-To: <559933@nixpkgs.nixlore.dev>
References: <559933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559933/commits/9ee3a0fe1f4b0210f477f483bac255bbd5af89a1
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drop the !=1.9.0 exclusion via pythonRelaxDeps; the underlying HTML
repr performance bug in scikit-learn 1.9.0 is fixed by the patch in
python3Packages.scikit-learn.

Assisted-by: Claude Sonnet 4.6 <noreply@anthropic.com>
---
 pkgs/development/python-modules/nilearn/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/nilearn/default.nix b/pkgs/development/python-modules/nilearn/default.nix
index dc87a47e0a35..bf2bee0d2461 100644
--- a/pkgs/development/python-modules/nilearn/default.nix
+++ b/pkgs/development/python-modules/nilearn/default.nix
@@ -48,6 +48,12 @@ buildPythonPackage (finalAttrs: {
     hatch-vcs
   ];
 
+  # nilearn excludes scikit-learn 1.9.0 due to a sluggish HTML repr bug,
+  # which is fixed by the patch applied to python3Packages.scikit-learn.
+  pythonRelaxDeps = [
+    "scikit-learn"
+  ];
+
   dependencies = [
     joblib
     nibabel
