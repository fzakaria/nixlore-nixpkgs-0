From: "Marius DAVID" <git@mariusdavid.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] borgbackup: fix build failure
Date: Tue, 28 Jul 2026 18:28:08 +0000
Message-ID: <546780.patch.998e7b434a61@nixpkgs.nixlore.dev>
In-Reply-To: <546780@nixpkgs.nixlore.dev>
References: <546780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546780/commits/998e7b434a615cda69609b10bdb1be13f1cd2321
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/borgbackup/package.nix | 21 ---------------------
 1 file changed, 21 deletions(-)

diff --git a/pkgs/by-name/bo/borgbackup/package.nix b/pkgs/by-name/bo/borgbackup/package.nix
index c7424e43108d..59014c064d18 100644
--- a/pkgs/by-name/bo/borgbackup/package.nix
+++ b/pkgs/by-name/bo/borgbackup/package.nix
@@ -4,7 +4,6 @@
   acl,
   e2fsprogs,
   fetchFromGitHub,
-  fetchpatch,
   libb2,
   lz4,
   openssh,
@@ -33,26 +32,6 @@ python.pkgs.buildPythonApplication (finalAttrs: {
     hash = "sha256-jkFF+nNZL8lEXgworFLNoEKTr2LgCat1fOFlTh7AWs4=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "msgspec-1.2.0-compat.patch";
-      url = "https://github.com/borgbackup/borg/commit/364438f58c86aebd157b55bd2202afaf5945e008.patch";
-      excludes = [ "docs/changes.rst" ];
-      hash = "sha256-YhZDD6i2cn7p00Dgmpqi8uGJzFZzixMZmHPcZroB1sE=";
-    })
-    (fetchpatch {
-      name = "msgspec-1.2.1-compat.patch";
-      url = "https://github.com/borgbackup/borg/commit/8abdd3b8bf065dceecd52d2b22d92b3c407a7c1d.patch";
-      excludes = [ "docs/changes.rst" ];
-      hash = "sha256-bvSRxEzNvejG6PQFkeNDuQB7Zd4/EYPEZkrgjpgQ9Ss=";
-    })
-    (fetchpatch {
-      name = "msgspec-1.2.1-unpacker-compat.patch";
-      url = "https://github.com/borgbackup/borg/commit/b09bbed3de095d6ac9d69a42a486ec18523046dc.patch";
-      hash = "sha256-F8CIqOcQOLdYn7srsev2op0pgkgt8zdkc5DQUH1c6xg=";
-    })
-  ];
-
   postPatch = ''
     # sandbox does not support setuid/setgid/sticky bits
     substituteInPlace src/borg/testsuite/archiver.py \
