From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/test-driver: Use Python's `callPackage`
Date: Fri, 06 Feb 2026 21:13:26 +0000
Message-ID: <487754.patch.0474cd659afa@nixpkgs.nixlore.dev>
In-Reply-To: <487754@nixpkgs.nixlore.dev>
References: <487754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487754/commits/0474cd659afa6bc0cc92d58f0fbbf2d70f3b70c7
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original code meant `nix-shell` didn't pass the relevant arguments to `default.nix`:

> error: evaluation aborted with the following error message:
> 'lib.customisation.callPackageWith: Function called without required
> argument "buildPythonApplication" at
> […]/nixos/lib/test-driver/default.nix:4'

Co-Authored-By: Jacek Galowicz <jacek@galowicz.de>
---
 nixos/lib/test-driver/shell.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/lib/test-driver/shell.nix b/nixos/lib/test-driver/shell.nix
index 8879b1a0dc4c..9f3e34868be2 100644
--- a/nixos/lib/test-driver/shell.nix
+++ b/nixos/lib/test-driver/shell.nix
@@ -1,4 +1,4 @@
 {
   pkgs ? import ../../.. { },
 }:
-pkgs.callPackage ./default.nix { }
+pkgs.python3Packages.callPackage ./default.nix { }
