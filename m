From: "Sam Estep" <sam@samestep.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] laszip: fix aarch64-darwin build
Date: Fri, 15 May 2026 18:40:31 +0000
Message-ID: <520587.patch.31b039ecf1ab@nixpkgs.nixlore.dev>
In-Reply-To: <520587@nixpkgs.nixlore.dev>
References: <520587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520587/commits/31b039ecf1abf7b3dd65bf749a91ed97ea9775f2
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex:gpt-5.5
---
 pkgs/by-name/la/laszip/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/la/laszip/package.nix b/pkgs/by-name/la/laszip/package.nix
index 18d1351e6063..e0c450fbe9f6 100644
--- a/pkgs/by-name/la/laszip/package.nix
+++ b/pkgs/by-name/la/laszip/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   fixDarwinDylibNames,
 }:
@@ -17,6 +18,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-xZ8IFnqrGt47lN+C6/ibgbIWqpObDf4RHPaGMXw0WZ4=";
   };
 
+  patches = [
+    # Fix aarch64-darwin build.
+    (fetchpatch {
+      url = "https://github.com/LASzip/LASzip/commit/2274e52076c5f4cbe2d826d690c21713ddd842b4.patch";
+      hash = "sha256-C6AOJSY8JJCNNA5Fuz3OiQpzSFO/PwI6Wj+WBUW948k=";
+    })
+  ];
+
   hardeningDisable = [ "format" ]; # -Werror=format-security
 
   nativeBuildInputs = [
