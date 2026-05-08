From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pipenv-poetry-migrate: relax typer bound to fix build
Date: Fri, 08 May 2026 11:20:08 +0000
Message-ID: <518031.patch.1f0e7ee29f96@nixpkgs.nixlore.dev>
In-Reply-To: <518031@nixpkgs.nixlore.dev>
References: <518031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518031/commits/1f0e7ee29f965704cd8a09229c622209acbcf4a1
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pipenv-poetry-migrate/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pi/pipenv-poetry-migrate/package.nix b/pkgs/by-name/pi/pipenv-poetry-migrate/package.nix
index e91edb7f3326..5eede3ded518 100644
--- a/pkgs/by-name/pi/pipenv-poetry-migrate/package.nix
+++ b/pkgs/by-name/pi/pipenv-poetry-migrate/package.nix
@@ -18,6 +18,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   build-system = [ python3Packages.poetry-core ];
 
+  pythonRelaxDeps = [ "typer" ];
+
   dependencies = with python3Packages; [
     setuptools # for pkg_resources
     tomlkit
