From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] nixos-vars: Remove scuffed postInstall in favour of setuptools.package-data
Date: Wed, 29 Jul 2026 18:51:33 +0000
Message-ID: <547171.patch.6c62e01d9990@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/6c62e01d99905e9afad1e43df6bc50df132d4a11
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is there in order to copy the static nix files the python code
needs to be able to reference.

Signed-off-by: prescientmoon <git@moonythm.dev>
---
 pkgs/by-name/ni/nixos-vars/nix-vars.nix   | 4 ----
 pkgs/by-name/ni/nixos-vars/pyproject.toml | 3 +++
 2 files changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-vars/nix-vars.nix b/pkgs/by-name/ni/nixos-vars/nix-vars.nix
index 3efac3f1074f..001a68e9d6cc 100644
--- a/pkgs/by-name/ni/nixos-vars/nix-vars.nix
+++ b/pkgs/by-name/ni/nixos-vars/nix-vars.nix
@@ -15,8 +15,4 @@ buildPythonApplication {
       ./pyproject.toml
     ];
   };
-
-  postInstall = ''
-    cp -r nix_vars/nix $out/lib/python3.13/site-packages/nix_vars
-  '';
 }
diff --git a/pkgs/by-name/ni/nixos-vars/pyproject.toml b/pkgs/by-name/ni/nixos-vars/pyproject.toml
index 96cfd5d31b7e..9950099e9330 100644
--- a/pkgs/by-name/ni/nixos-vars/pyproject.toml
+++ b/pkgs/by-name/ni/nixos-vars/pyproject.toml
@@ -4,3 +4,6 @@ version = "0.1.0"
 
 [project.scripts]
 nix-vars = "nix_vars.cli:main"
+
+[tool.setuptools.package-data]
+nix_vars = ["nix/*"]
