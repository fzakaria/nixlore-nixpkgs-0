From: "KangaZero" <samuelyongw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bkt: 0.8.0 -> 0.8.2
Date: Tue, 18 Aug 2026 12:27:01 +0000
Message-ID: <553899.patch.2126027357b4@nixpkgs.nixlore.dev>
In-Reply-To: <553899@nixpkgs.nixlore.dev>
References: <553899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553899/commits/2126027357b47c6d8ed667103e48752ce12180dd
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added `versionCheckHook`, `nix-update-script` and `changelog`
Replaced `sha-256` attr with `hash`
Added `checkFlags` to skip test `cache_dirs_multi_user` that requires
the use of `sudo` which nix sandbox does not have
---
 pkgs/by-name/bk/bkt/package.nix | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bk/bkt/package.nix b/pkgs/by-name/bk/bkt/package.nix
index e47629030255..5d20fdec3a41 100644
--- a/pkgs/by-name/bk/bkt/package.nix
+++ b/pkgs/by-name/bk/bkt/package.nix
@@ -2,24 +2,37 @@
   rustPlatform,
   fetchFromGitHub,
   lib,
+  versionCheckHook,
+  nix-update-script,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
 
   pname = "bkt";
-  version = "0.8.0";
+  version = "0.8.2";
 
   src = fetchFromGitHub {
     owner = "dimo414";
     repo = "bkt";
     tag = finalAttrs.version;
-    sha256 = "sha256-XQK7oZfutqCvFoGzMH5G5zoGvqB8YaXSdrwjS/SVTNU=";
+    hash = "sha256-qb7uRvCAXCayDIg8yQfF/Yxe0pNvR3giCQYmMIur2rM=";
   };
 
-  cargoHash = "sha256-4CY2A6mPTfGhqUh+nNg6eaTIVwA9ZtgH5jHQDGHnK4c=";
+  cargoHash = "sha256-locf3k0jIT9RNQS9yCUtOpj4oKo5pOBU3CEYAJDbaPU=";
+
+  checkFlags = [
+    # Requires the use of "sudo" cmd which nix sandbox does not have
+    "--skip=cli::cache_dirs_multi_user"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Subprocess caching utility";
     homepage = "https://github.com/dimo414/bkt";
+    changelog = "https://github.com/dimo414/bkt/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.mangoiv ];
     mainProgram = "bkt";
