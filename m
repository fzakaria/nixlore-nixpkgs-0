From: =?utf-8?q?L=C3=A9ana?= <leana.jiang+git@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coqPackages: withPackage should use coq from the scope
Date: Wed, 09 Sep 2026 10:09:23 +0000
Message-ID: <561553.patch.7ecdb3c08d96@nixpkgs.nixlore.dev>
In-Reply-To: <561553@nixpkgs.nixlore.dev>
References: <561553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561553/commits/7ecdb3c08d965c90f8b1f332a658fd2a6fa2f494
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously if one override the coq package in the coqPackages scope, the
withPackages attribute don't follow, and a wrong instance of coq will be
used.

Not-cherry-picked-because: coqPackges.rocq-core didn't exist in 26.05
---
 pkgs/top-level/coq-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
index b2cd7f2ada19..b20a8773758d 100644
--- a/pkgs/top-level/coq-packages.nix
+++ b/pkgs/top-level/coq-packages.nix
@@ -48,7 +48,7 @@ let
           withPackages =
             f:
             (callPackage ../applications/science/logic/coq/with-packages.nix {
-              inherit coq;
+              inherit (self) coq;
             })
               (f self);
         };
