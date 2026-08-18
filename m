From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] python3Packages.typer-config: 1.4.3 -> 1.5.1
Date: Tue, 18 Aug 2026 19:11:48 +0000
Message-ID: <554025.patch.0ce49acdb4b7@nixpkgs.nixlore.dev>
In-Reply-To: <554025@nixpkgs.nixlore.dev>
References: <554025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554025/commits/0ce49acdb4b7c2d9841b59b22a2dfe2d588de67a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/maxb2/typer-config/blob/1.5.1/CHANGELOG.md
---
 pkgs/development/python-modules/typer-config/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/typer-config/default.nix b/pkgs/development/python-modules/typer-config/default.nix
index b3447e2bfc9d..6b51c17cf31e 100644
--- a/pkgs/development/python-modules/typer-config/default.nix
+++ b/pkgs/development/python-modules/typer-config/default.nix
@@ -14,19 +14,19 @@
 
 buildPythonPackage rec {
   pname = "typer-config";
-  version = "1.4.3";
+  version = "1.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "maxb2";
     repo = "typer-config";
     tag = version;
-    hash = "sha256-pR32E6zdlfNpzIS4u/WOCxuqrnjDWZYiroUu92RBHVM=";
+    hash = "sha256-gWe4Eo4WyjpQ3ZHzp1sIIo0L/EfnZMwR6EKfPtYSKuY=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.7.19,<0.8.0" "uv_build"
+      --replace-fail "uv_build>=0.7.19,<0.11.0" "uv_build"
   '';
 
   build-system = [ uv-build ];
