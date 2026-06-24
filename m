From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] rns: use `passthru.withLxmf`
Date: Wed, 24 Jun 2026 20:57:40 +0000
Message-ID: <535074.patch.d94065c5dd12@nixpkgs.nixlore.dev>
In-Reply-To: <535074@nixpkgs.nixlore.dev>
References: <535074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535074/commits/d94065c5dd1280a15f63eb75a80740c2097bbbe5
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rn/rns/package.nix | 17 +----------------
 1 file changed, 1 insertion(+), 16 deletions(-)

diff --git a/pkgs/by-name/rn/rns/package.nix b/pkgs/by-name/rn/rns/package.nix
index b8d2c34c937b..b2ca3ae7a2f9 100644
--- a/pkgs/by-name/rn/rns/package.nix
+++ b/pkgs/by-name/rn/rns/package.nix
@@ -2,19 +2,4 @@
   python3Packages,
 }:
 
-let
-  pythonPackages = python3Packages.overrideScope (
-    self: super: {
-      lxmf = super.lxmf.override {
-        propagateRns = false;
-      };
-    }
-  );
-in
-pythonPackages.toPythonApplication (
-  pythonPackages.rns.overridePythonAttrs (old: {
-    dependencies = old.dependencies ++ [
-      pythonPackages.lxmf
-    ];
-  })
-)
+python3Packages.toPythonApplication python3Packages.rns.withLxmf
