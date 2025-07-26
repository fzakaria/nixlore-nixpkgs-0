From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] build-support/php: let `vendorHash` be overridden correctly
Date: Sat, 26 Jul 2025 21:30:59 +0000
Message-ID: <428711.patch.a85eaf31c29b@nixpkgs.nixlore.dev>
In-Reply-To: <428711@nixpkgs.nixlore.dev>
References: <428711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428711/commits/a85eaf31c29bffc3d482014f94fd038409a793e8
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/php/builders/v2/build-composer-project.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/php/builders/v2/build-composer-project.nix b/pkgs/build-support/php/builders/v2/build-composer-project.nix
index dfa855691f91..4eae35d8081f 100644
--- a/pkgs/build-support/php/builders/v2/build-composer-project.nix
+++ b/pkgs/build-support/php/builders/v2/build-composer-project.nix
@@ -86,12 +86,12 @@ let
           inherit (finalAttrs)
             pname
             src
+            vendorHash
             version
             ;
           inherit
             php
             composer
-            vendorHash
             composerLock
             composerNoDev
             composerNoPlugins
