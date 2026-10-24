From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] archivy: remove wtforms override
Date: Sat, 24 Oct 2026 18:33:51 +0000
Message-ID: <578423.patch.25368aae35fd@nixpkgs.nixlore.dev>
In-Reply-To: <578423@nixpkgs.nixlore.dev>
References: <578423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578423/commits/25368aae35fdb707f4d1379feecfaf003203270f
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/archivy/package.nix | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ar/archivy/package.nix b/pkgs/by-name/ar/archivy/package.nix
index dd0102e4c1a0..3a2be09eb7d6 100644
--- a/pkgs/by-name/ar/archivy/package.nix
+++ b/pkgs/by-name/ar/archivy/package.nix
@@ -2,24 +2,13 @@
   lib,
   python3,
   fetchPypi,
+  fetchFromGitHub,
 }:
 
 let
   py = python3.override {
     self = py;
-    packageOverrides = self: super: {
-      wtforms = super.wtforms.overridePythonAttrs (oldAttrs: rec {
-        version = "2.3.1";
-
-        src = fetchPypi {
-          pname = "WTForms";
-          inherit version;
-          sha256 = "sha256-hhoTs65SHWcA2sOydxlwvTVKY7pwQ+zDqCtSiFlqGXI=";
-        };
-
-        doCheck = false;
-      });
-    };
+    packageOverrides = self: super: { };
   };
 in
 py.pkgs.buildPythonApplication rec {
