From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] limo: move patches out of unrar conditional
Date: Sun, 25 Oct 2026 21:08:41 +0000
Message-ID: <578979.patch.c65db39fd510@nixpkgs.nixlore.dev>
In-Reply-To: <578979@nixpkgs.nixlore.dev>
References: <578979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578979/commits/c65db39fd5101b50a9dae54a0dafc806688111c3
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/limo/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/limo/package.nix b/pkgs/by-name/li/limo/package.nix
index c9baacc17940..c805bdcf24d7 100644
--- a/pkgs/by-name/li/limo/package.nix
+++ b/pkgs/by-name/li/limo/package.nix
@@ -30,16 +30,17 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-ZnGDEoZLKlbtAzPKg5dIisvV1pR+Usu6m71zRQBa9ig=";
   };
 
-  patches = lib.optionals (!withUnrar) [
-    # remove `unrar` as fallback when libarchive fails
-    ./remove-unrar.patch
-
+  patches = [
     # https://github.com/limo-app/limo/issues/190
     # https://github.com/limo-app/limo/pull/191
     ./libloot-compat.patch
 
     # fix build on gcc16
     ./fix-gcc16.patch
+  ]
+  ++ lib.optionals (!withUnrar) [
+    # remove `unrar` as fallback when libarchive fails
+    ./remove-unrar.patch
   ];
 
   strictDeps = true;
