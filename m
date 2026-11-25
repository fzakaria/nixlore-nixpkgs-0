From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] powerpipe: fix build with system libs
Date: Wed, 25 Nov 2026 05:03:24 +0000
Message-ID: <592823.patch.6af0bf54de88@nixpkgs.nixlore.dev>
In-Reply-To: <592823@nixpkgs.nixlore.dev>
References: <592823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592823/commits/6af0bf54de880f8799c479b92295a92015b929d0
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/po/powerpipe/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/po/powerpipe/package.nix b/pkgs/by-name/po/powerpipe/package.nix
index 73ba753006b0..e10ed9bb6f96 100644
--- a/pkgs/by-name/po/powerpipe/package.nix
+++ b/pkgs/by-name/po/powerpipe/package.nix
@@ -1,11 +1,13 @@
 {
   buildGoModule,
+  duckdb,
   fetchFromGitHub,
   installShellFiles,
   lib,
   makeWrapper,
   nix-update-script,
   powerpipe,
+  sqlite,
   testers,
 }:
 
@@ -28,6 +30,11 @@ buildGoModule (finalAttrs: {
     makeWrapper
   ];
 
+  buildInputs = [
+    duckdb
+    sqlite
+  ];
+
   ldflags = [
     "-s"
     "-w"
