From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mealie: unpin 'pyhumps'
Date: Mon, 30 Mar 2026 10:48:51 +0000
Message-ID: <504959.patch.c682eb4b53c9@nixpkgs.nixlore.dev>
In-Reply-To: <504959@nixpkgs.nixlore.dev>
References: <504959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504959/commits/c682eb4b53c94409f3e83bea5f0d3b98cfe79689
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mealie/package.nix | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
index e06c9f633010..d475fbd20914 100644
--- a/pkgs/by-name/me/mealie/package.nix
+++ b/pkgs/by-name/me/mealie/package.nix
@@ -24,14 +24,6 @@ let
 
   pythonpkgs = python3Packages;
   python = pythonpkgs.python;
-  pyhumps38 = python3Packages.pyhumps.overrideAttrs (oldAttrs: {
-    src = pkgs.fetchFromGitHub {
-      owner = "nficano";
-      repo = "humps";
-      tag = "v3.8.0";
-      hash = "sha256-ElL/LY2V2Z3efdV5FnDy9dSoBltULrzxsjaOx+7W9Oo=";
-    };
-  });
 in
 pythonpkgs.buildPythonApplication rec {
   pname = "mealie";
@@ -75,7 +67,7 @@ pythonpkgs.buildPythonApplication rec {
       psycopg2 # pgsql optional-dependencies
       pydantic
       pydantic-settings
-      pyhumps38
+      pyhumps
       pyjwt
       python-dateutil
       python-dotenv
