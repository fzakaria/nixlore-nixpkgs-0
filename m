From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] ghmap: use `toPythonApplication`
Date: Sun, 15 Feb 2026 09:27:29 +0000
Message-ID: <490609.patch.2f88bfe2cc0a@nixpkgs.nixlore.dev>
In-Reply-To: <490609@nixpkgs.nixlore.dev>
References: <490609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490609/commits/2f88bfe2cc0a8dda101176b4953e5a676df6f847
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghmap/package.nix | 43 +------------------------------
 1 file changed, 1 insertion(+), 42 deletions(-)

diff --git a/pkgs/by-name/gh/ghmap/package.nix b/pkgs/by-name/gh/ghmap/package.nix
index 42f0ee327e95..4b60a24e41c3 100644
--- a/pkgs/by-name/gh/ghmap/package.nix
+++ b/pkgs/by-name/gh/ghmap/package.nix
@@ -1,42 +1 @@
-{
-  lib,
-  python3Packages,
-  fetchFromGitHub,
-}:
-
-python3Packages.buildPythonApplication (finalAttrs: {
-  pname = "ghmap";
-  version = "2.0.3";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "uhourri";
-    repo = "ghmap";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-UF7Zxrm+thZeAKPiCaI5t4NbDzuUU3oosPsb0Cgv9t0=";
-  };
-
-  build-system = with python3Packages; [
-    setuptools
-  ];
-
-  dependencies = with python3Packages; [
-    tqdm
-  ];
-
-  pythonImportsCheck = [
-    "ghmap"
-  ];
-
-  nativeCheckInputs = with python3Packages; [
-    pytestCheckHook
-  ];
-
-  meta = {
-    description = "Python tool for mapping GitHub events to contributor activities";
-    homepage = "https://github.com/uhourri/ghmap";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-    mainProgram = "ghmap";
-  };
-})
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.ghmap
