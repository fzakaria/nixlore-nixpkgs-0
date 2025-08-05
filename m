From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ci/tarball: build with Nix 2.30
Date: Tue, 05 Aug 2025 09:16:59 +0000
Message-ID: <431124.patch.6884dd65da41@nixpkgs.nixlore.dev>
In-Reply-To: <431124@nixpkgs.nixlore.dev>
References: <431124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431124/commits/6884dd65da41ca624772832191bf920727fd41e8
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We had to avoid 2.28 / 2.29 due to performance regressions, but this
should work well again with Nix 2.30.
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
