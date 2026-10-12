From: "Moritz Heidkamp" <moritz@twoticketsplease.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] chicken: Make eggDerivation's test command more robust
Date: Mon, 12 Oct 2026 11:08:47 +0000
Message-ID: <573155.patch.5a99420fcb78@nixpkgs.nixlore.dev>
In-Reply-To: <573155@nixpkgs.nixlore.dev>
References: <573155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573155/commits/5a99420fcb78e49ab0e25762694e157c10a57abf
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/chicken/common/eggDerivation.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/chicken/common/eggDerivation.nix b/pkgs/development/compilers/chicken/common/eggDerivation.nix
index 8e239d4896e3..4ca4116469cd 100644
--- a/pkgs/development/compilers/chicken/common/eggDerivation.nix
+++ b/pkgs/development/compilers/chicken/common/eggDerivation.nix
@@ -187,10 +187,7 @@ lib.extendMkDerivation {
             addChickenRepositoryPath "$out"
             addChickenRepositoryPath "$dev"
             export PATH="$out/bin:$PATH"
-            (
-              cd tests
-              csi -s run.scm ${eggName} "${version}"
-            )
+            (cd tests && csi -s run.scm ${eggName} ${lib.escapeShellArg version})
           fi
 
           runHook postInstallCheck
