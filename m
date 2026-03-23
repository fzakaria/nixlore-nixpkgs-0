From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] khard: disable man page generation due to upstream issue with sphinx 9
Date: Mon, 23 Mar 2026 14:08:17 +0000
Message-ID: <502658.patch.b851c0d7f0d7@nixpkgs.nixlore.dev>
In-Reply-To: <502658@nixpkgs.nixlore.dev>
References: <502658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502658/commits/b851c0d7f0d76d0d88b9ae492d9d5815db84677d
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See: https://github.com/lucc/khard/issues/352
---
 pkgs/by-name/kh/khard/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/kh/khard/package.nix b/pkgs/by-name/kh/khard/package.nix
index 029d689f8528..dff54ca96191 100644
--- a/pkgs/by-name/kh/khard/package.nix
+++ b/pkgs/by-name/kh/khard/package.nix
@@ -18,14 +18,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   build-system = with python3.pkgs; [
     setuptools
     setuptools-scm
-    sphinxHook
-    sphinx-argparse
-    sphinx-autoapi
-    sphinx-autodoc-typehints
   ];
 
-  sphinxBuilders = [ "man" ];
-
   dependencies = with python3.pkgs; [
     configobj
     ruamel-yaml
