From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ansible-doctor: fix compatibility with dynaconf 3.3
Date: Wed, 29 Jul 2026 07:17:02 +0000
Message-ID: <546989.patch.04df0a04f9cd@nixpkgs.nixlore.dev>
In-Reply-To: <546989@nixpkgs.nixlore.dev>
References: <546989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546989/commits/04df0a04f9cdff96200ea4906f07a4e18e5d404a
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ansible-doctor/package.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/by-name/an/ansible-doctor/package.nix b/pkgs/by-name/an/ansible-doctor/package.nix
index 483f3733b048..be03633471d8 100644
--- a/pkgs/by-name/an/ansible-doctor/package.nix
+++ b/pkgs/by-name/an/ansible-doctor/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   python3Packages,
   fetchFromGitHub,
+  fetchpatch,
   versionCheckHook,
   writableTmpDirAsHomeHook,
 }:
@@ -42,6 +43,21 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pythonRelaxDeps = true;
 
+  # dynaconf >= 3.3 honours fresh_vars: those keys are re-read from the
+  # loaders on every get(), discarding the default written by the validator.
+  # Commit 70df7a0add (the dynaconf 3.3.2 bump) dropped fresh_vars; v8.3.3
+  # predates that commit, so this patch backports the change.
+  patches = lib.optionals (lib.versionOlder finalAttrs.version "8.3.4") [
+    (fetchpatch {
+      url = "https://github.com/thegeeklab/ansible-doctor/commit/70df7a0add.patch";
+      hash = "sha256-OmTKFFOgB3kaVvEowm+5/K2k/8CxLZPilQ9nmEKtEmw=";
+      excludes = [
+        "poetry.lock"
+        "pyproject.toml"
+      ];
+    })
+  ];
+
   doCheck = true;
 
   pythonImportsCheck = [ "ansibledoctor" ];
