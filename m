From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/62] duckdb: fix treefmt
Date: Mon, 20 Jul 2026 18:53:35 +0000
Message-ID: <543944.patch.61af2273a8a6@nixpkgs.nixlore.dev>
In-Reply-To: <543944@nixpkgs.nixlore.dev>
References: <543944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543944/commits/61af2273a8a60e41bccf1bdec45225e1dcb2fb41
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

regressed in 4f1b1fac3d3d16854a998e3f2171f2f42e18dbae (unstable).
regressed in 113d68d960290e9d2468f4a1957f92dd30611933 (26.05).

(cherry picked from commit 7197da8faaf7a3bf729a787e7f5c65c3f5ccd789)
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
