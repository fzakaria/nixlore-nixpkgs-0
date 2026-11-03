From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fselect: fix forced system libraries
Date: Tue, 03 Nov 2026 22:12:22 +0000
Message-ID: <582848.patch.3716705026b9@nixpkgs.nixlore.dev>
In-Reply-To: <582848@nixpkgs.nixlore.dev>
References: <582848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582848/commits/3716705026b9991aa87f15e969eef0e410810ea8
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fs/fselect/package.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fs/fselect/package.nix b/pkgs/by-name/fs/fselect/package.nix
index be3a2cf9ceab..a10a36271348 100644
--- a/pkgs/by-name/fs/fselect/package.nix
+++ b/pkgs/by-name/fs/fselect/package.nix
@@ -5,6 +5,10 @@
   rustPlatform,
   installShellFiles,
   libiconv,
+  pkg-config,
+  libgit2,
+  xz,
+  zstd,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -20,8 +24,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-BZKNLOv4PtEyZUETxh4JPL0mXyV2PRrtmg4ROvVLHRY=";
 
-  nativeBuildInputs = [ installShellFiles ];
-  buildInputs = lib.optional stdenv.hostPlatform.isDarwin libiconv;
+  nativeBuildInputs = [
+    installShellFiles
+    pkg-config
+  ];
+  buildInputs = [
+    libgit2
+    xz
+    zstd
+  ]
+  ++ lib.optional stdenv.hostPlatform.isDarwin libiconv;
 
   postInstall = ''
     installManPage docs/fselect.1
