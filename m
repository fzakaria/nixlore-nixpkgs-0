From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fvs2: 0.2.0 -> 0.9.0
Date: Tue, 04 Aug 2026 19:33:10 +0000
Message-ID: <549270.patch.77eacf63a35c@nixpkgs.nixlore.dev>
In-Reply-To: <549270@nixpkgs.nixlore.dev>
References: <549270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549270/commits/77eacf63a35caf3df2037a35d592cdbb34a8810a
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fv/fvs2/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/fv/fvs2/package.nix b/pkgs/by-name/fv/fvs2/package.nix
index ff4fb1a1e201..5af2caeaea38 100644
--- a/pkgs/by-name/fv/fvs2/package.nix
+++ b/pkgs/by-name/fv/fvs2/package.nix
@@ -2,27 +2,31 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  git,
 }:
 let
   core = fetchFromGitHub {
     owner = "fvs-lab";
     repo = "core";
-    tag = "v0.0.1";
-    hash = "sha256-IBNNa5LGjtPNWhI0PC0NX8rK8z2LnfzOpKpDE1TZQhw=";
+    tag = "v0.1.1";
+    hash = "sha256-vEQhV9wInqxgJlSyhgp0BV5VaYBJVtqcPrdN2NP33i4=";
   };
 in
 buildGoModule (finalAttrs: {
   pname = "fvs2";
-  version = "0.2.0";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "fvs-lab";
     repo = "fvs2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wod+GzJ/tCl0dlAv0PM9I1TG9l96SujrOkSlEsgXp5U=";
+    hash = "sha256-lJZd9QbvjArYMSXG6qHcaxaAe5UOPpko/TXD2L8yxDA=";
   };
 
-  vendorHash = "sha256-MDizWAeXJW0YTMrGEtk3Ulvx0InW0EgytrtE9O7T3Ps=";
+  vendorHash = "sha256-FUst0ccxpZS3NjvthQQE7CVlULWPhXj8KA2cOoksLGI=";
+
+  # Needed for build time tests
+  nativeBuildInputs = [ git ];
 
   preBuild = ''
     cp -r ${core} ../core
