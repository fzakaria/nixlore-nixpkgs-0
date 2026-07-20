From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] duckdb: fix formatting
Date: Mon, 20 Jul 2026 15:12:05 +0000
Message-ID: <543884.patch.594e430227d5@nixpkgs.nixlore.dev>
In-Reply-To: <543884@nixpkgs.nixlore.dev>
References: <543884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543884/commits/594e430227d50486c8135c44418a7f4cf18fc4bc
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bad formatting was introduced in [1]. [2] is an example of CI failing
because of this.

[1] https://github.com/NixOS/nixpkgs/commit/4f1b1fac3d3d16854a998e3f2171f2f42e18dbae
[2] https://github.com/NixOS/nixpkgs/actions/runs/29751373427/job/88382507271
---
 pkgs/by-name/du/duckdb/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/du/duckdb/package.nix b/pkgs/by-name/du/duckdb/package.nix
index 4497dbf3e10e..9c86d318fa57 100644
--- a/pkgs/by-name/du/duckdb/package.nix
+++ b/pkgs/by-name/du/duckdb/package.nix
@@ -157,8 +157,7 @@ stdenv.mkDerivation (finalAttrs: {
       runHook preInstallCheck
       (($(ulimit -n) < 1024)) && ulimit -n 1024
 
-      HOME="$(mktemp -d)" ${LD_LIBRARY_PATH}="$lib/lib" ./test/unittest ${toString excludes}${
-        lib.optionalString stdenv.hostPlatform.isx86_64 " >/dev/null" }
+      HOME="$(mktemp -d)" ${LD_LIBRARY_PATH}="$lib/lib" ./test/unittest ${toString excludes}${lib.optionalString stdenv.hostPlatform.isx86_64 " >/dev/null"}
 
       runHook postInstallCheck
     '';
