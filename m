From: "Daniel Woffinden" <daw@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iso4217parse: fix updateScript and changelog URL
Date: Sat, 07 Nov 2026 22:46:57 +0000
Message-ID: <584729.patch.3d68f1b15a55@nixpkgs.nixlore.dev>
In-Reply-To: <584729@nixpkgs.nixlore.dev>
References: <584729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584729/commits/3d68f1b15a55100010c84a2f7f7d0544216b2dd5
X-GitHub-Login: dwoffinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pass --version=branch to nix-update-script while tracking an unstable revision so nixpkgs-update does not rewrite version to 0.6.2 without updating rev (see #584220). Also fix meta.changelog to strip the -unstable suffix and include the v tag prefix.

Assisted-by: Antigravity (Gemini 4 Argon)
---
 pkgs/development/python-modules/iso4217parse/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/iso4217parse/default.nix b/pkgs/development/python-modules/iso4217parse/default.nix
index 25e6d1f28dcd..4485aecc4c75 100644
--- a/pkgs/development/python-modules/iso4217parse/default.nix
+++ b/pkgs/development/python-modules/iso4217parse/default.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   nix-update-script,
   poetry-core,
-  fetchpatch,
   pytest-cov-stub,
   pytestCheckHook,
   iso3166,
@@ -37,12 +36,14 @@ buildPythonPackage (finalAttrs: {
     iso3166
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
 
   meta = {
     description = "Parse currencies (symbols and codes) from and to ISO4217";
     homepage = "https://github.com/tammoippen/iso4217parse";
-    changelog = "https://github.com/tammoippen/iso4217parse/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/tammoippen/iso4217parse/releases/tag/v${lib.head (lib.splitString "-" finalAttrs.version)}";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.dwoffinden ];
   };
