From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lxmf: simplify
Date: Wed, 24 Jun 2026 20:57:39 +0000
Message-ID: <535074.patch.4f83cf346539@nixpkgs.nixlore.dev>
In-Reply-To: <535074@nixpkgs.nixlore.dev>
References: <535074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535074/commits/4f83cf346539972226b81ed4b3b6ebadc90c3b73
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lx/lxmf/package.nix | 11 +----------
 1 file changed, 1 insertion(+), 10 deletions(-)

diff --git a/pkgs/by-name/lx/lxmf/package.nix b/pkgs/by-name/lx/lxmf/package.nix
index c3768b15a883..d200c0f715f5 100644
--- a/pkgs/by-name/lx/lxmf/package.nix
+++ b/pkgs/by-name/lx/lxmf/package.nix
@@ -2,13 +2,4 @@
   python3Packages,
 }:
 
-let
-  pythonPackages = python3Packages.overrideScope (
-    self: super: {
-      lxmf = super.lxmf.override {
-        propagateRns = true;
-      };
-    }
-  );
-in
-pythonPackages.toPythonApplication pythonPackages.lxmf
+python3Packages.toPythonApplication python3Packages.lxmf
