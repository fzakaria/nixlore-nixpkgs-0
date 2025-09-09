From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] dqlite: remove
Date: Tue, 09 Sep 2025 02:51:30 +0000
Message-ID: <441370.patch.891a5b75a4b9@nixpkgs.nixlore.dev>
In-Reply-To: <441370@nixpkgs.nixlore.dev>
References: <441370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441370/commits/891a5b75a4b99956904c161e44297ca705a0aaee
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only exists in Nixpkgs as an LXD dependency
---
 pkgs/by-name/dq/dqlite/package.nix | 68 ------------------------------
 1 file changed, 68 deletions(-)
 delete mode 100644 pkgs/by-name/dq/dqlite/package.nix

diff --git a/pkgs/by-name/dq/dqlite/package.nix b/pkgs/by-name/dq/dqlite/package.nix
deleted file mode 100644
index 773791e299d2..000000000000
--- a/pkgs/by-name/dq/dqlite/package.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch2,
-  autoreconfHook,
-  pkg-config,
-  file,
-  libuv,
-  raft-canonical,
-  sqlite,
-  lxd-lts,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "dqlite";
-  version = "1.18.1";
-
-  src = fetchFromGitHub {
-    owner = "canonical";
-    repo = "dqlite";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-7ou077ozbpH21PcvEEcprr4UYJ/X398Ph9dh5C3YyBQ=";
-  };
-
-  patches = [
-    (fetchpatch2 {
-      url = "https://github.com/canonical/dqlite/commit/be453628ce782167f6652c055e600908e2641da7.patch?full_index=1";
-      hash = "sha256-5DvZ1TW6QmE/heh/RjV395gSgwKM5XnqxqznfYQPC/Y=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    autoreconfHook
-    file
-    pkg-config
-  ];
-  buildInputs = [
-    libuv
-    raft-canonical.dev
-    sqlite
-  ];
-
-  enableParallelBuilding = true;
-
-  # tests fail
-  doCheck = false;
-
-  outputs = [
-    "dev"
-    "out"
-  ];
-
-  passthru.tests = {
-    inherit lxd-lts;
-  };
-
-  meta = {
-    description = ''
-      Expose a SQLite database over the network and replicate it across a
-      cluster of peers
-    '';
-    homepage = "https://dqlite.io/";
-    license = lib.licenses.asl20;
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
-  };
-})
