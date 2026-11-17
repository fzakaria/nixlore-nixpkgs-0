From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] fetchFromGitHub: pass position as pos so meta.position takes effect
Date: Tue, 17 Nov 2026 13:10:50 +0000
Message-ID: <589507.patch.bd5484983ef5@nixpkgs.nixlore.dev>
In-Reply-To: <589507@nixpkgs.nixlore.dev>
References: <589507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589507/commits/bd5484983ef5783b71b5f254eb06aae3ad52e46e
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgithub/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
index 60ae818c84a7..4d45e3172145 100644
--- a/pkgs/build-support/fetchgithub/default.nix
+++ b/pkgs/build-support/fetchgithub/default.nix
@@ -154,6 +154,7 @@ decorate (
               rev = finalAttrs.revCustom;
             };
             revCustom = rev;
+            ${if position != null then "pos" else null} = position;
           };
           passthru = {
             gitRepoUrl = "${baseUrl}.git";
@@ -173,6 +174,7 @@ decorate (
               owner
               repo
               ;
+            ${if position != null then "pos" else null} = position;
           };
         }
     )
@@ -232,8 +234,6 @@ decorate (
               };
         }
         // meta.identifiers or { };
-        # to indicate where derivation originates, similar to make-derivation.nix's mkDerivation
-        ${if position != null then "position" else null} = "${position.file}:${toString position.line}";
       };
     }
   )
