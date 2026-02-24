From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libpqxx: use lib.meta.availableOn to only run tests when supported
Date: Tue, 24 Feb 2026 14:02:42 +0000
Message-ID: <493674.patch.f1d081c57073@nixpkgs.nixlore.dev>
In-Reply-To: <493674@nixpkgs.nixlore.dev>
References: <493674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493674/commits/f1d081c57073e7337b0d19ff18614e1b6136fcc7
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libpqxx/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libpqxx/package.nix b/pkgs/by-name/li/libpqxx/package.nix
index 4eff4a03f24e..e98cfecd72c4 100644
--- a/pkgs/by-name/li/libpqxx/package.nix
+++ b/pkgs/by-name/li/libpqxx/package.nix
@@ -58,7 +58,7 @@ gcc14Stdenv.mkDerivation (finalAttrs: {
     "--enable-shared"
   ];
 
-  doCheck = true;
+  doCheck = lib.meta.availableOn stdenv.hostPlatform postgresqlTestHook;
 
   enableParallelBuilding = true;
 
