From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] python3Packages.pydantic-monty: ignore pytes 10 deprecations
Date: Tue, 14 Jul 2026 15:39:25 +0000
Message-ID: <541843.patch.eb9477950775@nixpkgs.nixlore.dev>
In-Reply-To: <541843@nixpkgs.nixlore.dev>
References: <541843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541843/commits/eb947795077579a1ccd1a1560d7826a90f145302
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydantic-monty/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pydantic-monty/default.nix b/pkgs/development/python-modules/pydantic-monty/default.nix
index e4fc0a102225..2a1278e72f22 100644
--- a/pkgs/development/python-modules/pydantic-monty/default.nix
+++ b/pkgs/development/python-modules/pydantic-monty/default.nix
@@ -47,6 +47,7 @@ buildPythonPackage (finalAttrs: {
   pytestFlags = [
     "--config-file"
     "crates/monty-python/pyproject.toml"
+    "-Wignore::pytest.PytestRemovedIn10Warning"
   ];
 
   disabledTests = [
