From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] git-statuses: add libgit2
Date: Tue, 03 Nov 2026 17:34:28 +0000
Message-ID: <582758.patch.5fe1513267c2@nixpkgs.nixlore.dev>
In-Reply-To: <582758@nixpkgs.nixlore.dev>
References: <582758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582758/commits/5fe1513267c2dffcbc1671d73ab7a27d21ba9528
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix: https://hydra.nixos.org/build/352583457
```
  > PKG_CONFIG_PATH=/nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev/lib/pkgconfig PKG_CONFIG_ALLOW_SYSTEM_LIBS=1 PKG_CONFIG_ALLOW_SYSTEM_CFLAGS=1 pkg-config --libs --cflags libgit2 'libgit2 >= 1.9.4' 'libgit2 < 1.10.0'

  pkg-config output:
    Package libgit2 was not found in the pkg-config search path.
    Perhaps you should add the directory containing `libgit2.pc'
    to the PKG_CONFIG_PATH environment variable
    No package 'libgit2' found
    Package libgit2 was not found in the pkg-config search path.
    Perhaps you should add the directory containing `libgit2.pc'
    to the PKG_CONFIG_PATH environment variable
    No package 'libgit2' found
    Package libgit2 was not found in the pkg-config search path.
    Perhaps you should add the directory containing `libgit2.pc'
    to the PKG_CONFIG_PATH environment variable
    No package 'libgit2' found

  The system library `libgit2` required by crate `libgit2-sys` was not found.
  The file `libgit2.pc` needs to be installed and the PKG_CONFIG_PATH environment variable must contain its parent directory.
  PKG_CONFIG_PATH contains the following:
      - /nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev/lib/pkgconfig

  HINT: you may need to install a package such as libgit2, libgit2-dev or libgit2-devel.
```
---
 pkgs/by-name/gi/git-statuses/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gi/git-statuses/package.nix b/pkgs/by-name/gi/git-statuses/package.nix
index a94d7885bed5..85818977611a 100644
--- a/pkgs/by-name/gi/git-statuses/package.nix
+++ b/pkgs/by-name/gi/git-statuses/package.nix
@@ -4,6 +4,7 @@
   rustPlatform,
   installShellFiles,
   pkg-config,
+  libgit2,
   openssl,
   git,
   versionCheckHook,
@@ -32,6 +33,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pkg-config
   ];
   buildInputs = [
+    libgit2
     openssl
   ];
 
