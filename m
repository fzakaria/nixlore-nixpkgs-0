From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jupyterlite-core: only match stable releases
Date: Wed, 18 Nov 2026 16:56:26 +0000
Message-ID: <589997.patch.f6030ba4e53b@nixpkgs.nixlore.dev>
In-Reply-To: <589997@nixpkgs.nixlore.dev>
References: <589997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589997/commits/f6030ba4e53b85280f65000eab0fa31187313e00
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in update script.
---
 .../python-modules/jupyterlite-core/default.nix           | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/jupyterlite-core/default.nix b/pkgs/development/python-modules/jupyterlite-core/default.nix
index 8a956f5ba8d2..b9ed53f74aac 100644
--- a/pkgs/development/python-modules/jupyterlite-core/default.nix
+++ b/pkgs/development/python-modules/jupyterlite-core/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  nix-update-script,
 
   # build-system
   hatchling,
@@ -43,6 +44,13 @@ buildPythonPackage (finalAttrs: {
     "jupyterlite_core"
   ];
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex=^v(\\d+).(\\d+).(\\d+)$"
+      "--use-github-releases"
+    ];
+  };
+
   meta = {
     description = "Wasm powered Jupyter running in the browser";
     homepage = "https://github.com/jupyterlite/jupyterlite";
