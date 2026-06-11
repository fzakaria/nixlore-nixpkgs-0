From: "Emre Sahin" <emre.tr@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.tests.condaExamplePackage: fix eval warning for buildInputs
Date: Thu, 11 Jun 2026 10:00:05 +0000
Message-ID: <530678.patch.046a0c6211c5@nixpkgs.nixlore.dev>
In-Reply-To: <530678@nixpkgs.nixlore.dev>
References: <530678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530678/commits/046a0c6211c5085d5977974ae6f1cc75a3e436f5
X-GitHub-Login: esahin90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/tests.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/python/tests.nix b/pkgs/development/interpreters/python/tests.nix
index fd0d21577379..30920e4b8154 100644
--- a/pkgs/development/interpreters/python/tests.nix
+++ b/pkgs/development/interpreters/python/tests.nix
@@ -261,9 +261,7 @@ let
             condaUnpackHook
             condaInstallHook
           ]);
-          buildInputs = [
-            pythonCondaPackages.condaPatchelfLibs
-          ];
+          buildInputs = pythonCondaPackages.condaPatchelfLibs;
           propagatedBuildInputs = with python.pkgs; [
             chardet
             idna
