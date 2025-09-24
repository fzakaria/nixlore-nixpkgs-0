From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] (squash me?) hack: recurseForDerivations ends up unset T_T
Date: Wed, 24 Sep 2025 03:35:56 +0000
Message-ID: <445694.patch.e25cbd067ac2@nixpkgs.nixlore.dev>
In-Reply-To: <445694@nixpkgs.nixlore.dev>
References: <445694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445694/commits/e25cbd067ac2ebef9bc8b19e2d890eb376b926c1
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/darwin/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index de340af16f02..a192e82c0341 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -1247,6 +1247,7 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
                 ))
                 // {
                   inherit (super."llvmPackages_${llvmVersion}") override;
+                  recurseForDerivations = true;
                 };
             }
           ];
