From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libzip: enable strictDeps
Date: Sun, 11 Oct 2026 21:14:23 +0000
Message-ID: <572967.patch.cbf6a6cee5ab@nixpkgs.nixlore.dev>
In-Reply-To: <572967@nixpkgs.nixlore.dev>
References: <572967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572967/commits/cbf6a6cee5abb698443ea367125abadc1e349387
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libzip/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libzip/package.nix b/pkgs/by-name/li/libzip/package.nix
index daaa09933718..c66d1eec115c 100644
--- a/pkgs/by-name/li/libzip/package.nix
+++ b/pkgs/by-name/li/libzip/package.nix
@@ -44,6 +44,8 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optionals withOpenssl [ openssl ]
     ++ lib.optionals withZstd [ zstd ];
 
+  strictDeps = true;
+
   # Don't build the regression tests because they don't build with
   # pkgsStatic and are not executed anyway.
   cmakeFlags = [ "-DBUILD_REGRESS=0" ];
