From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.wtforms-htmx-components: don't use versioned wtforms
Date: Sat, 05 Dec 2026 14:30:50 +0000
Message-ID: <597949.patch.cb60bc0f333a@nixpkgs.nixlore.dev>
In-Reply-To: <597949@nixpkgs.nixlore.dev>
References: <597949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597949/commits/cb60bc0f333ab7e0a61ae86fb485d4a3405a9f09
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixup on https://github.com/NixOS/nixpkgs/pull/581494#pullrequestreview-5907182303

(cherry picked from commit 7f9e9d2000405ef97626cb323ae91e5b80436fa8)
---
 .../python-modules/wtforms-htmx-components/default.nix      | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/wtforms-htmx-components/default.nix b/pkgs/development/python-modules/wtforms-htmx-components/default.nix
index db6d548b5c37..d6effd6cb349 100644
--- a/pkgs/development/python-modules/wtforms-htmx-components/default.nix
+++ b/pkgs/development/python-modules/wtforms-htmx-components/default.nix
@@ -3,16 +3,13 @@
   buildPythonPackage,
   fetchFromGitHub,
   uv-build,
-  wtforms_3_3,
+  wtforms,
   wtforms-htmx,
   pytestCheckHook,
   flask,
   nix-update-script,
 }:
 
-let
-  wtforms = wtforms_3_3;
-in
 buildPythonPackage (finalAttrs: {
   pname = "wtforms-htmx-components";
   version = "0.3.0";
@@ -57,5 +54,6 @@ buildPythonPackage (finalAttrs: {
     changelog = "https://github.com/yaal-coop/wtforms-htmx-components/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ erictapen ];
+    broken = lib.versionOlder wtforms.version "3.3.0";
   };
 })
