From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.wtforms-htmx: don't use versioned wtforms
Date: Sat, 05 Dec 2026 14:30:51 +0000
Message-ID: <597949.patch.7840d118ce3c@nixpkgs.nixlore.dev>
In-Reply-To: <597949@nixpkgs.nixlore.dev>
References: <597949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597949/commits/7840d118ce3cc82fb038316e69c4d67e8d75ad9e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixup on https://github.com/NixOS/nixpkgs/pull/581494#pullrequestreview-5907182303

(cherry picked from commit a283d51cb9485f0b552591d3045e224e47c82adf)
---
 pkgs/development/python-modules/wtforms-htmx/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/wtforms-htmx/default.nix b/pkgs/development/python-modules/wtforms-htmx/default.nix
index bda89c539d6a..466562a9d42e 100644
--- a/pkgs/development/python-modules/wtforms-htmx/default.nix
+++ b/pkgs/development/python-modules/wtforms-htmx/default.nix
@@ -3,16 +3,13 @@
   buildPythonPackage,
   fetchFromGitHub,
   uv-build,
-  wtforms_3_3,
+  wtforms,
   nix-update-script,
   pytestCheckHook,
   pytest-xdist,
   flask,
 }:
 
-let
-  wtforms = wtforms_3_3;
-in
 buildPythonPackage (finalAttrs: {
   pname = "wtforms-htmx";
   version = "0.1.3";
@@ -57,5 +54,6 @@ buildPythonPackage (finalAttrs: {
     changelog = "https://github.com/yaal-coop/wtforms-htmx/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ erictapen ];
+    broken = lib.versionOlder wtforms.version "3.3.0";
   };
 })
