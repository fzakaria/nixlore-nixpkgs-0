From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] mediagoblin: use wtforms 3.2 for now
Date: Sat, 24 Oct 2026 18:33:52 +0000
Message-ID: <578423.patch.be033368a1b0@nixpkgs.nixlore.dev>
In-Reply-To: <578423@nixpkgs.nixlore.dev>
References: <578423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578423/commits/be033368a1b0838267745164f2173ae5510527cb
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mediagoblin/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/me/mediagoblin/package.nix b/pkgs/by-name/me/mediagoblin/package.nix
index eb956ae26a84..63edc0e1fbc6 100644
--- a/pkgs/by-name/me/mediagoblin/package.nix
+++ b/pkgs/by-name/me/mediagoblin/package.nix
@@ -13,6 +13,14 @@ let
   pythonPackages = python3Packages.overrideScope (
     final: prev: {
       paste = prev.paste.override { setuptools = prev.setuptools_80; };
+      wtforms = prev.wtforms.overridePythonAttrs (oldAttrs: {
+        version = "3.2.1";
+        src = oldAttrs.src.override {
+          owner = "pallets-eco";
+          tag = "3.2.1";
+          hash = "sha256-jwjP/wkk8MdNJbPE8MlkrH4DyR304Ju41nN4lMo3jFs=";
+        };
+      });
     }
   );
 
