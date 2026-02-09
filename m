From: "Jean-Marie Gaillourdet" <jm@gaillourdet.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbt: meta.mainProgram attribute set to 'sbt'
Date: Mon, 09 Feb 2026 10:35:43 +0000
Message-ID: <488688.patch.e268b5f56369@nixpkgs.nixlore.dev>
In-Reply-To: <488688@nixpkgs.nixlore.dev>
References: <488688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488688/commits/e268b5f5636971fef5b64f9fba5299230fc2019d
X-GitHub-Login: jm-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

E.g. when applying bubblewrap jails with jail.nix to sbt, to reduce the
blast radius of software delivery chain attacks, a warning is emitted by
the lib.meta.getExe function. But this does not depend on the external
jails.nix project, at all. This happens with every caller of the getExe
function on sbt inside nixpkgs as well.

    evaluation warning: getExe: Package "sbt-1.11.7" does not have the
    meta.mainProgram attribute. We'll assume that the main program has
    the same name for now, but this behavior is deprecated, because it
    leads to surprising errors when the assumption does not hold. If the
    package has a main program, please set `meta.mainProgram` in its
    definition to make this warning go away. Otherwise, if the package
    does not have a main program, or if you don't control its
    definition, use getExe' to specify the name to the program, such as
    lib.getExe' foo "bar".

(cherry picked from commit 2b15fac9ffef56c2628fb78f53d9ad07a432e7fa)
---
 pkgs/development/tools/build-managers/sbt/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/build-managers/sbt/default.nix b/pkgs/development/tools/build-managers/sbt/default.nix
index 77783c9d1860..5d6815bab564 100644
--- a/pkgs/development/tools/build-managers/sbt/default.nix
+++ b/pkgs/development/tools/build-managers/sbt/default.nix
@@ -64,5 +64,6 @@ stdenv.mkDerivation (finalAttrs: {
       kashw2
     ];
     platforms = lib.platforms.unix;
+    mainProgram = "sbt";
   };
 })
