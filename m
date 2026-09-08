From: =?utf-8?q?L=C3=A9ana?= <leana.jiang+git@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coqPackages: {withPackage,rocq-core} should use coq from the scope
Date: Tue, 08 Sep 2026 17:29:23 +0000
Message-ID: <561336.patch.3d94f6a0f305@nixpkgs.nixlore.dev>
In-Reply-To: <561336@nixpkgs.nixlore.dev>
References: <561336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561336/commits/3d94f6a0f3056fbad8c1c54c58338e1b4d8208dc
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously if one override the coq package in the coqPackages scope, the
withPackages and rocq-core attribute don't follow, and a wrong instance
of coq will be used.
---
 pkgs/top-level/coq-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
index 1faa8097f120..5bf2eb0ca15c 100644
--- a/pkgs/top-level/coq-packages.nix
+++ b/pkgs/top-level/coq-packages.nix
@@ -59,13 +59,13 @@ let
           withPackages =
             f:
             (callPackage ../applications/science/logic/coq/with-packages.nix {
-              inherit coq;
+              inherit (self) coq;
             })
               (f self);
         };
       });
 
-      rocq-core = coq;
+      rocq-core = self.coq;
 
       contribs = lib.recurseIntoAttrs (callPackage ../development/rocq-modules/contribs { });
 
