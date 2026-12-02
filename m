From: "Yifei Sun" <ysun@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixVersions.git: 2.37pre20261124_e7386085 -> 2.37pre20261202_edcb7373
Date: Wed, 02 Dec 2026 15:55:50 +0000
Message-ID: <596683.patch.0ede4281fbdb@nixpkgs.nixlore.dev>
In-Reply-To: <596683@nixpkgs.nixlore.dev>
References: <596683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596683/commits/0ede4281fbdbb08a431f7755dc165b49b15d9656
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 00e02b615345..b8deee2d730b 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -226,17 +226,17 @@ lib.makeExtensible (
           src = fetchFromGitHub {
             owner = "NixOS";
             repo = "nix";
-            rev = "e7386085ec51667d4b1d2b130f3a07ca93f50edc";
-            hash = "sha256-uD5rnTrWA0BFQffenPCIQrlZAxAMM2l9vgzk8rrSDxc=";
+            rev = "edcb73734cd2cbecca76dff7c4db28f06cc0522e";
+            hash = "sha256-AmIYNNhX6FcVksjI4yqMOrkAL4w91MN/jfYdJvGHhIc=";
           };
         in
         (nixDependencies.callPackage ./modular/packages.nix {
-          version = "2.37pre20261124_${lib.substring 0 8 src.rev}";
+          version = "2.37pre20261202_${lib.substring 0 8 src.rev}";
           inherit teams;
           otherSplices = generateSplicesForNixComponents "nixComponents_git";
           src = removeFunctionalTests commonDisabledTests src;
-        }).appendPatches
-          [ ];
+        }).overrideScope
+          (_: _: { boost = pkgs.boost193; });
 
       git = addTests "git" self.nixComponents_git.nix-everything;
 
