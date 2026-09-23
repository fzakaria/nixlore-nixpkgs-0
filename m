From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] file: always run tests
Date: Wed, 23 Sep 2026 07:02:43 +0000
Message-ID: <566094.patch.b41e03e2d523@nixpkgs.nixlore.dev>
In-Reply-To: <566094@nixpkgs.nixlore.dev>
References: <566094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566094/commits/b41e03e2d523f86fb317ad2c174f238bb5e91724
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/file/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/file/package.nix b/pkgs/by-name/fi/file/package.nix
index 9e1f9ddb492b..c0f19cfe8b8c 100644
--- a/pkgs/by-name/fi/file/package.nix
+++ b/pkgs/by-name/fi/file/package.nix
@@ -50,8 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   buildInputs = [ zlib ] ++ lib.optional stdenv.hostPlatform.isMinGW libgnurx;
 
-  # https://bugs.astron.com/view.php?id=382
-  doCheck = !stdenv.buildPlatform.isMusl;
+  doCheck = true;
 
   # In native builds, it will use the newly-compiled file instead.
   makeFlags = lib.optional (
