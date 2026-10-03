From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] duckdb: prevent excessive log spam
Date: Sat, 03 Oct 2026 18:57:06 +0000
Message-ID: <569926.patch.881112e13ed5@nixpkgs.nixlore.dev>
In-Reply-To: <569926@nixpkgs.nixlore.dev>
References: <569926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569926/commits/881112e13ed52bc288bcf5ef981a2e11d53ef701
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

duckdb has been regularly hitting "log limit exceeded" on hydra for some
platforms: https://hydra.nixos.org/build/347100928. this seems to be due
to excessive appearance of "-Wsfinae-incomplete", potentially as a
result of the upgrade to gcc 16. while these warnings are probably worth
fixing, they are simply warnings and should not cause builds on hydra to
fail, so let's silence them as a short-term solution.
---
 pkgs/by-name/du/duckdb/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/du/duckdb/package.nix b/pkgs/by-name/du/duckdb/package.nix
index 555ba3a1cf12..6958e97117f3 100644
--- a/pkgs/by-name/du/duckdb/package.nix
+++ b/pkgs/by-name/du/duckdb/package.nix
@@ -68,6 +68,10 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals (!canExecute) [
     (lib.cmakeFeature "DUCKDB_EXPLICIT_PLATFORM" duckdbPlatform)
+  ]
+  ++ lib.optionals stdenv.cc.isGNU [
+    # causes massive amounts of logs, exceeding hydra's limits on some platforms
+    (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-Wno-sfinae-incomplete")
   ];
 
   doInstallCheck = canExecute;
