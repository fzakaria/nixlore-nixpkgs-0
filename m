From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sapling: add missing `zstd` and `libgit2` depends
Date: Sun, 08 Nov 2026 21:41:47 +0000
Message-ID: <585130.patch.44c11e541327@nixpkgs.nixlore.dev>
In-Reply-To: <585130@nixpkgs.nixlore.dev>
References: <585130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585130/commits/44c11e5413270449bf6e5dd269c8509917f05f92
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the build fails on `master` as
https://hydra.nixos.org/build/352535090:

```
The system library `libzstd` required by crate `zstd-sys` was not found.
```

ZHF: #584347
---
 pkgs/by-name/sa/sapling/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/sa/sapling/package.nix b/pkgs/by-name/sa/sapling/package.nix
index 7772f1c6f28b..9c698f495815 100644
--- a/pkgs/by-name/sa/sapling/package.nix
+++ b/pkgs/by-name/sa/sapling/package.nix
@@ -7,8 +7,10 @@
   curl,
   gettext,
   libclang,
+  libgit2,
   pkg-config,
   openssl,
+  zstd,
   rustPlatform,
   rustc,
   fetchYarnDeps,
@@ -152,7 +154,9 @@ python312Packages.buildPythonApplication {
   ++ lib.optionals stdenv.hostPlatform.isLinux [ gettext ];
 
   buildInputs = [
+    libgit2
     openssl
+    zstd
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     curl
