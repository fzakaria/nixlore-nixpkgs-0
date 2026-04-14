From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixpkgs/release-checks: fix url-literal warns after Nix upgrade
Date: Tue, 14 Apr 2026 12:21:10 +0000
Message-ID: <509947.patch.ea42261b90da@nixpkgs.nixlore.dev>
In-Reply-To: <509947@nixpkgs.nixlore.dev>
References: <509947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509947/commits/ea42261b90daac4abe9d40d9b43b746016304717
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/326503233/nixlog/2/tail
---
 pkgs/top-level/nixpkgs-basic-release-checks.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/nixpkgs-basic-release-checks.nix b/pkgs/top-level/nixpkgs-basic-release-checks.nix
index 7ec445402772..1c7e60655985 100644
--- a/pkgs/top-level/nixpkgs-basic-release-checks.nix
+++ b/pkgs/top-level/nixpkgs-basic-release-checks.nix
@@ -57,7 +57,7 @@ pkgs.runCommand "nixpkgs-release-checks"
           nix-env -f $src \
               --show-trace --argstr system "$platform" \
               --arg config '{ allowAliases = false; allowDeprecatedx86_64Darwin = true; }' \
-              --option experimental-features 'no-url-literals' \
+              --option lint-url-literals fatal \
               -qa --drv-path --system-filter \* --system \
               "''${opts[@]}" 2> eval-warnings.log > packages1
         )
@@ -73,7 +73,7 @@ pkgs.runCommand "nixpkgs-release-checks"
         nix-env -f $src2 \
             --show-trace --argstr system "$platform" \
             --arg config '{ allowAliases = false; allowDeprecatedx86_64Darwin = true; }' \
-            --option experimental-features 'no-url-literals' \
+            --option lint-url-literals fatal \
             -qa --drv-path --system-filter \* --system \
             "''${opts[@]}" > packages2
 
@@ -96,7 +96,7 @@ pkgs.runCommand "nixpkgs-release-checks"
         nix-env -f $src \
             --show-trace --argstr system "$platform" \
             --arg config '{ allowAliases = false; allowDeprecatedx86_64Darwin = true; }' \
-            --option experimental-features 'no-url-literals' \
+            --option lint-url-literals fatal \
             -qa --drv-path --system-filter \* --system --meta --xml \
             "''${opts[@]}" > /dev/null
     done
