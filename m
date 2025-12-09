From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] makeImpureTest: preserve NIXPKGS_ALLOW_UNFREE env var in sudo call
Date: Tue, 09 Dec 2025 19:16:43 +0000
Message-ID: <469378.patch.58ec2660295e@nixpkgs.nixlore.dev>
In-Reply-To: <469378@nixpkgs.nixlore.dev>
References: <469378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469378/commits/58ec2660295ed761e9fbd0d164168af3528419a5
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/make-impure-test.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/make-impure-test.nix b/pkgs/build-support/make-impure-test.nix
index 3a462964b3d2..10dd7ef1867e 100644
--- a/pkgs/build-support/make-impure-test.nix
+++ b/pkgs/build-support/make-impure-test.nix
@@ -92,7 +92,7 @@ let
 
     ${prepareRunCommands}
 
-    sudo nix-build --option extra-sandbox-paths '${sandboxPathsList}' ${lib.escapeShellArgs nixFlags} -A ${testPath} "$@"
+    sudo --preserve-env=NIXPKGS_ALLOW_UNFREE nix-build --option extra-sandbox-paths '${sandboxPathsList}' ${lib.escapeShellArgs nixFlags} -A ${testPath} "$@"
   '';
 in
 # The main output is the run script, inject the derivation for the actual test
