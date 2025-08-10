From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] ci/tarball: build with Nix 2.30
Date: Sun, 10 Aug 2025 11:53:03 +0000
Message-ID: <432504.patch.2ef4c0aa1e33@nixpkgs.nixlore.dev>
In-Reply-To: <432504@nixpkgs.nixlore.dev>
References: <432504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432504/commits/2ef4c0aa1e33421f41268fd3f2240ec4d410eef6
X-GitHub-Login: Sean-on-Git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We had to avoid 2.28 / 2.29 due to performance regressions, but this
should work well again with Nix 2.30.

(cherry picked from commit 6884dd65da41ca624772832191bf920727fd41e8)
---
 ci/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/ci/default.nix b/ci/default.nix
index 1f87117d39fc..eaa1879c34b4 100644
--- a/ci/default.nix
+++ b/ci/default.nix
@@ -124,8 +124,6 @@ rec {
     };
     officialRelease = false;
     inherit pkgs lib-tests;
-    # 2.28 / 2.29 take 9x longer than 2.30 or Lix.
-    # TODO: Switch back to nixVersions.latest
-    nix = pkgs.lix;
+    nix = pkgs.nixVersions.latest;
   };
 }
