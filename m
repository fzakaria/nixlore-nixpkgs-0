From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tamarin-prover: mark as broken
Date: Thu, 23 Oct 2025 10:34:09 +0000
Message-ID: <454844.patch.ec4ed42ca79a@nixpkgs.nixlore.dev>
In-Reply-To: <454844@nixpkgs.nixlore.dev>
References: <454844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454844/commits/ec4ed42ca79a653057adcc621ef4eb3987ce695b
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This keeps showing up in haskell-updates' build reports, but is not
automatically marked broken by our scripts, because it is a top-level
package.

Let's mark it as broken until somebody can get around to fixing it.
---
 pkgs/applications/science/logic/tamarin-prover/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/science/logic/tamarin-prover/default.nix b/pkgs/applications/science/logic/tamarin-prover/default.nix
index c03d1825e152..6d382ed87d3d 100644
--- a/pkgs/applications/science/logic/tamarin-prover/default.nix
+++ b/pkgs/applications/science/logic/tamarin-prover/default.nix
@@ -32,6 +32,9 @@ let
     description = "Security protocol verification in the symbolic model";
     maintainers = [ lib.maintainers.thoughtpolice ];
     hydraPlatforms = lib.platforms.linux; # maude is broken on darwin
+    # Has been broken for a while now:
+    # https://hydra.nixos.org/job/nixpkgs/trunk/tamarin-prover.x86_64-linux
+    broken = true;
   };
 
   # tamarin use symlinks to the LICENSE and Setup.hs files, so for these sublibraries
