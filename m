From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixpkgs-plugin-update: fix deprecation logic
Date: Mon, 12 Jan 2026 21:36:37 +0000
Message-ID: <479500.patch.aba822a14af5@nixpkgs.nixlore.dev>
In-Reply-To: <479500@nixpkgs.nixlore.dev>
References: <479500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479500/commits/aba822a14af56dee032712d87468ce68fccad12a
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Didn't properly finish the rename procedure.

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 .../nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py  | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py
index fdc09bafa2dd..1a54775d1dd2 100644
--- a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py
+++ b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py
@@ -1042,6 +1042,7 @@ def check_results(
             if redirect is not None:
                 redirects.update({pdesc: redirect})
                 new_pdesc = PluginDesc(redirect, pdesc.branch, pdesc.alias)
+                result.name = new_pdesc.name
             plugins.append((new_pdesc, result))
 
     if len(failures) == 0:
