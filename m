From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pygitguardian: 1.30.0 -> 1.32.0
Date: Tue, 16 Jun 2026 12:45:28 +0000
Message-ID: <532318.patch.d93ddfa53bbe@nixpkgs.nixlore.dev>
In-Reply-To: <532318@nixpkgs.nixlore.dev>
References: <532318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532318/commits/d93ddfa53bbe5f999667dfd8c80fc25eda7e9093
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/GitGuardian/py-gitguardian/releases/tag/v1.31.0
https://github.com/GitGuardian/py-gitguardian/releases/tag/v1.32.0

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 .../python-modules/pygitguardian/default.nix        | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/pygitguardian/default.nix b/pkgs/development/python-modules/pygitguardian/default.nix
index 64d46ce9d32f..51cccda9e2e1 100644
--- a/pkgs/development/python-modules/pygitguardian/default.nix
+++ b/pkgs/development/python-modules/pygitguardian/default.nix
@@ -15,21 +15,16 @@
 
 buildPythonPackage rec {
   pname = "pygitguardian";
-  version = "1.30.0";
+  version = "1.32.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "GitGuardian";
     repo = "py-gitguardian";
     tag = "v${version}";
-    hash = "sha256-8kKTqthpkH3A5secb8TqbM+/twA77R81y80MOPNQZPA=";
+    hash = "sha256-f8DkRwgtwaB5R78zklAI0ZvA2gfSwsHFOS3IgDgcEEo=";
   };
 
-  pythonRelaxDeps = [
-    "marshmallow-dataclass"
-    "setuptools"
-  ];
-
   build-system = [ pdm-backend ];
 
   dependencies = [
@@ -53,10 +48,8 @@ buildPythonPackage rec {
   meta = {
     description = "Library to access the GitGuardian API";
     homepage = "https://github.com/GitGuardian/py-gitguardian";
-    changelog = "https://github.com/GitGuardian/py-gitguardian/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/GitGuardian/py-gitguardian/blob/${src.rev}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
-    # https://github.com/GitGuardian/py-gitguardian/issues/167
-    broken = lib.versionAtLeast marshmallow.version "4";
   };
 }
