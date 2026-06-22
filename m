From: "Jan C Kaldestad" <janchristian@acos.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kcl: fix installCheckPhase for new run subcommand
Date: Mon, 22 Jun 2026 06:16:02 +0000
Message-ID: <534155.patch.22b2a5912313@nixpkgs.nixlore.dev>
In-Reply-To: <534155@nixpkgs.nixlore.dev>
References: <534155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534155/commits/22b2a5912313c20e95ad940b3f62633dddfea35a
X-GitHub-Login: janck76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kc/kcl/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/kc/kcl/package.nix b/pkgs/by-name/kc/kcl/package.nix
index c6c1e4a70e65..3b36c50c5afb 100644
--- a/pkgs/by-name/kc/kcl/package.nix
+++ b/pkgs/by-name/kc/kcl/package.nix
@@ -51,7 +51,7 @@ buildGoModule (finalAttrs: {
     runHook preInstallCheck
     set -o pipefail
     $out/bin/kcl --version | grep $version
-    $out/bin/kcl <(echo 'hello = "KCL"') | grep "hello: KCL"
+    $out/bin/kcl run <(echo 'hello = "KCL"') | grep "hello: KCL"
     runHook postInstallCheck
   '';
 
