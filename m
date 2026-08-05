From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.patchright: mark broken
Date: Wed, 05 Aug 2026 21:28:18 +0000
Message-ID: <549675.patch.8c27e9199977@nixpkgs.nixlore.dev>
In-Reply-To: <549675@nixpkgs.nixlore.dev>
References: <549675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549675/commits/8c27e9199977f49eab8f7a21be4365182edba280
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't actually contain the patchright project.
---
 pkgs/development/python-modules/patchright/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/patchright/default.nix b/pkgs/development/python-modules/patchright/default.nix
index f36176539867..340dba3762b9 100644
--- a/pkgs/development/python-modules/patchright/default.nix
+++ b/pkgs/development/python-modules/patchright/default.nix
@@ -35,6 +35,11 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = [ ];
 
   meta = {
+    # From https://github.com/Kaliiiiiiiiii-Vinyzu/patchright-python/blob/main/pyproject.toml:
+    #     Only for test Runs, does not relate to actual Patchright package
+    # To package the correct project, replicate the following GitHub workflow:
+    # https://github.com/Kaliiiiiiiiii-Vinyzu/patchright-python/blob/main/.github/workflows/patchright_release.yml
+    broken = true;
     description = "Undetected Python version of the Playwright testing and automation library";
     homepage = "https://github.com/Kaliiiiiiiiii-Vinyzu/patchright-python";
     changelog = "https://github.com/Kaliiiiiiiiii-Vinyzu/patchright-python/releases/tag/v${finalAttrs.src.tag}";
