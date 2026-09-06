From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] sqlite: Apply Fedora patch to fix test/fts3corrupt4.test on big-endian
Date: Sun, 06 Sep 2026 08:51:53 +0000
Message-ID: <560469.patch.e9fb8846f956@nixpkgs.nixlore.dev>
In-Reply-To: <560469@nixpkgs.nixlore.dev>
References: <560469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560469/commits/e9fb8846f9568ae4eb1d5f82cab075b0b2be6afb
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/sqlite/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
index e0b704a2d582..7f4becd3b158 100644
--- a/pkgs/development/libraries/sqlite/default.nix
+++ b/pkgs/development/libraries/sqlite/default.nix
@@ -70,6 +70,14 @@ stdenv.mkDerivation (finalAttrs: {
       ];
       hash = "sha256-DLV2ML2zzjd1nEVScDF1sFDdZm1CrOWt5M10rRwXYCY=";
     })
+
+    # Fix fts3corrupt4.test failure on big-endian
+    # https://sqlite.org/forum/forumpost/40492f69f7
+    # Doesn't seem to have been submitted yet :(
+    (fetchurl {
+      url = "https://src.fedoraproject.org/rpms/sqlite/raw/faea37529752d0134154f3678443e2822a105834/f/sqlite-3.53.3-fix-fts3corrupt4-test.patch";
+      hash = "sha256-cfwBOomIjm8szInOqKZfg2lmRM9K663ujKR3wVmAtrE=";
+    })
   ]
   ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
     # Add a missing `-DBUILD_sqlite` to one place in the makefile
