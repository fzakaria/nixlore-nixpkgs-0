From: "Michael Hoang" <enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] matrix-continuwuity: build requires Rust 1.87+
Date: Sat, 04 Oct 2025 17:22:12 +0000
Message-ID: <448579.patch.1d00e937480f@nixpkgs.nixlore.dev>
In-Reply-To: <448579@nixpkgs.nixlore.dev>
References: <448579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448579/commits/1d00e937480f862844e93fea809f955aa1acecc3
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: rustPlatform points to 1.88 in NixOS 25.11
---
 pkgs/by-name/ma/matrix-continuwuity/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/matrix-continuwuity/package.nix b/pkgs/by-name/ma/matrix-continuwuity/package.nix
index a7c21310e492..bccc24e48bd3 100644
--- a/pkgs/by-name/ma/matrix-continuwuity/package.nix
+++ b/pkgs/by-name/ma/matrix-continuwuity/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  rustPlatform,
+  rustPackages_1_88,
   fetchFromGitea,
   pkg-config,
   bzip2,
@@ -19,6 +19,8 @@
   nixosTests,
 }:
 let
+  inherit (rustPackages_1_88) rustPlatform;
+
   rocksdb' =
     (rocksdb.override {
       inherit enableLiburing;
