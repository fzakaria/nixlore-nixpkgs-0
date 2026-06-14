From: "Alexis Lapierre" <128792625+Alexis-Lapierre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hydrus: 668 -> 673
Date: Sun, 14 Jun 2026 14:44:38 +0000
Message-ID: <531674.patch.bf2b43fd7a18@nixpkgs.nixlore.dev>
In-Reply-To: <531674@nixpkgs.nixlore.dev>
References: <531674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531674/commits/bf2b43fd7a18b911d39f0f6761640e34d6b0978c
X-GitHub-Login: Alexis-Lapierre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update a single move in installPhase, due to folder changes. (In version 669, `db` folder got moved to `static` folder).
---
 pkgs/by-name/hy/hydrus/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hy/hydrus/package.nix b/pkgs/by-name/hy/hydrus/package.nix
index 743bd933fd4d..ddcdfe8a0c10 100644
--- a/pkgs/by-name/hy/hydrus/package.nix
+++ b/pkgs/by-name/hy/hydrus/package.nix
@@ -16,14 +16,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "hydrus";
-  version = "668";
+  version = "673";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "hydrusnetwork";
     repo = "hydrus";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-F6sQ2AyAIE7z7GH942sgzVbufA5GHEazoG+4YN8cFxQ=";
+    hash = "sha256-VSKOwMg/gUm2v2YwbWWF0KxHaF1dJj9+Kh4ogGqDRNc=";
   };
 
   nativeBuildInputs = [
@@ -104,7 +104,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
     # Move the hydrus module and related directories
     mkdir -p $out/${python3Packages.python.sitePackages}
-    mv {hydrus,static,db} $out/${python3Packages.python.sitePackages}
+    mv hydrus static $out/${python3Packages.python.sitePackages}
     # Fix random files being marked with execute permissions
     chmod -x $out/${python3Packages.python.sitePackages}/static/*.{png,svg,ico}
     # Build docs
