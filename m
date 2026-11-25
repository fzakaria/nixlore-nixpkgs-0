From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] sq: fix build with system libs
Date: Wed, 25 Nov 2026 05:03:22 +0000
Message-ID: <592823.patch.2971d02de02f@nixpkgs.nixlore.dev>
In-Reply-To: <592823@nixpkgs.nixlore.dev>
References: <592823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592823/commits/2971d02de02f796467380b583b80d4784f70c4b8
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/sq/sq/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/sq/sq/package.nix b/pkgs/by-name/sq/sq/package.nix
index ff14b7174815..2a63bdbefef8 100644
--- a/pkgs/by-name/sq/sq/package.nix
+++ b/pkgs/by-name/sq/sq/package.nix
@@ -2,8 +2,10 @@
   lib,
   stdenv,
   buildGoModule,
+  duckdb,
   fetchFromGitHub,
   installShellFiles,
+  sqlite,
   testers,
   sq,
 }:
@@ -27,6 +29,11 @@ buildGoModule (finalAttrs: {
 
   nativeBuildInputs = [ installShellFiles ];
 
+  buildInputs = [
+    duckdb
+    sqlite
+  ];
+
   # Some tests violates sandbox constraints.
   doCheck = false;
 
