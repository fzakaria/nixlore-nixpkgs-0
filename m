From: "Andreas Wendleder" <andreas.wendleder@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.kfactory: relax typer dependency
Date: Fri, 28 Aug 2026 12:27:47 +0000
Message-ID: <557367.patch.53c6e2ecd2bf@nixpkgs.nixlore.dev>
In-Reply-To: <557367@nixpkgs.nixlore.dev>
References: <557367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557367/commits/53c6e2ecd2bfeee7b9e853a1fffa55af4a52ce3b
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kfactory declares typer<0.25,>=0.21.1, but nixpkgs currently pins
python3Packages.typer at 0.25.1 (see 1719162d8237, which reverted a
0.25.1 -> 0.26.8 bump). This makes kfactory (and its dependent
gdsfactory) fail pythonRuntimeDepsCheckHook and thus fail to build.

Verified kfactory's test suite (303 passed, 2 skipped) and gdsfactory's
build both succeed with typer 0.25.1.

Assisted-by: Claude Code (Claude Sonnet 5)
---
 pkgs/development/python-modules/kfactory/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/kfactory/default.nix b/pkgs/development/python-modules/kfactory/default.nix
index 8f5c041638a4..dca6e6aefb90 100644
--- a/pkgs/development/python-modules/kfactory/default.nix
+++ b/pkgs/development/python-modules/kfactory/default.nix
@@ -56,6 +56,7 @@ buildPythonPackage (finalAttrs: {
   pythonRelaxDeps = [
     "pydantic"
     "klayout"
+    "typer"
   ];
 
   dependencies = [
