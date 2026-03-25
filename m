From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calibre-web: relax wand dependency
Date: Wed, 25 Mar 2026 10:49:48 +0000
Message-ID: <503324.patch.8a0d6a1043af@nixpkgs.nixlore.dev>
In-Reply-To: <503324@nixpkgs.nixlore.dev>
References: <503324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503324/commits/8a0d6a1043afc8100ef1e2c3386a308169bc1aed
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changelog for wand[1] lists changes for `Image.save()` and
`Image.crop()`, which are the only changed functions used by
calibre-web. Both the changed functions should not change calibre-web
after a skimming of the usages in calibre-web.

[1]: https://docs.wand-py.org/en/0.7.0/changes.html#changelog-0-7
---
 pkgs/by-name/ca/calibre-web/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ca/calibre-web/package.nix b/pkgs/by-name/ca/calibre-web/package.nix
index c3d9d1406e6d..e16dce725598 100644
--- a/pkgs/by-name/ca/calibre-web/package.nix
+++ b/pkgs/by-name/ca/calibre-web/package.nix
@@ -135,6 +135,7 @@ python3Packages.buildPythonApplication rec {
     "regex"
     "tornado"
     "unidecode"
+    "Wand"
   ];
 
   nativeCheckInputs = lib.concatAttrValues optional-dependencies;
