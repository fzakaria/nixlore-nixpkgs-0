From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ssh-audit: Add maintainer
Date: Sun, 15 Nov 2026 15:07:46 +0000
Message-ID: <588628.patch.b5ac5ad1d227@nixpkgs.nixlore.dev>
In-Reply-To: <588628@nixpkgs.nixlore.dev>
References: <588628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588628/commits/b5ac5ad1d22795b59de256753d2cfde3891191e3
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 nixos/tests/ssh-audit.nix             | 6 +++++-
 pkgs/by-name/ss/ssh-audit/package.nix | 1 +
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/ssh-audit.nix b/nixos/tests/ssh-audit.nix
index 88232a9010d3..413db680eeb3 100644
--- a/nixos/tests/ssh-audit.nix
+++ b/nixos/tests/ssh-audit.nix
@@ -1,4 +1,4 @@
-{ pkgs, ... }:
+{ pkgs, lib, ... }:
 let
   sshKeys = import (pkgs.path + "/nixos/tests/ssh-keys.nix") pkgs;
   sshUsername = "any-user";
@@ -101,4 +101,8 @@ in
     )
     ${serverName}.succeed(f"exit $(systemctl show --property=ExecMainStatus --value {service_name})")
   '';
+
+  meta = {
+    inherit (pkgs.ssh-audit.meta) maintainers;
+  };
 }
diff --git a/pkgs/by-name/ss/ssh-audit/package.nix b/pkgs/by-name/ss/ssh-audit/package.nix
index b644f60e6bf4..4ee8a23affdc 100644
--- a/pkgs/by-name/ss/ssh-audit/package.nix
+++ b/pkgs/by-name/ss/ssh-audit/package.nix
@@ -44,6 +44,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [
+      l0b0
       tv
       SuperSandro2000
     ];
