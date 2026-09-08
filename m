From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruff, ty: set big-parallel requiredSystemFeatures
Date: Tue, 08 Sep 2026 05:27:52 +0000
Message-ID: <561147.patch.66a85154147c@nixpkgs.nixlore.dev>
In-Reply-To: <561147@nixpkgs.nixlore.dev>
References: <561147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561147/commits/66a85154147c38d8647514efa6787ae30c29839b
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

both of these seem to build very slowly with two cores.
all of the nixosTests depend on these packages so building them
on big-parallel machines will speed up staging-nixos-small jobsets.
---
 pkgs/by-name/ru/ruff/package.nix | 2 ++
 pkgs/by-name/ty/ty/package.nix   | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/pkgs/by-name/ru/ruff/package.nix b/pkgs/by-name/ru/ruff/package.nix
index b9bec9e6ea83..481e4ffa1558 100644
--- a/pkgs/by-name/ru/ruff/package.nix
+++ b/pkgs/by-name/ru/ruff/package.nix
@@ -88,6 +88,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     updateScript = nix-update-script { };
   };
 
+  requiredSystemFeatures = [ "big-parallel" ];
+
   meta = {
     description = "Extremely fast Python linter and code formatter";
     homepage = "https://github.com/astral-sh/ruff";
diff --git a/pkgs/by-name/ty/ty/package.nix b/pkgs/by-name/ty/ty/package.nix
index 8c0b34999a3e..02b88216d8f5 100644
--- a/pkgs/by-name/ty/ty/package.nix
+++ b/pkgs/by-name/ty/ty/package.nix
@@ -97,6 +97,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     updateScript = nix-update-script { };
   };
 
+  requiredSystemFeatures = [ "big-parallel" ];
+
   meta = {
     description = "Extremely fast Python type checker and language server, written in Rust";
     homepage = "https://github.com/astral-sh/ty";
