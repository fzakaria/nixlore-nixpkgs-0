From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] HACK: nix: disable tests on cygwin
Date: Tue, 30 Sep 2025 16:24:55 +0000
Message-ID: <447520.patch.d8842baf3e31@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/d8842baf3e3103f7c6a91dc50540afa5df06d011
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package-management/nix/modular/packaging/everything.nix   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/nix/modular/packaging/everything.nix b/pkgs/tools/package-management/nix/modular/packaging/everything.nix
index b93c0c1a9999..f37bbc87eab1 100644
--- a/pkgs/tools/package-management/nix/modular/packaging/everything.nix
+++ b/pkgs/tools/package-management/nix/modular/packaging/everything.nix
@@ -145,9 +145,9 @@ stdenv.mkDerivation (finalAttrs: {
     nix-fetchers-tests.tests.run
     nix-flake-tests.tests.run
 
-    # Make sure the functional tests have passed
-    nix-functional-tests
   ]
+  # Make sure the functional tests have passed
+  ++ lib.optional (!stdenv.buildPlatform.isCygwin) nix-functional-tests
   ++
     lib.optionals (!stdenv.hostPlatform.isStatic && stdenv.buildPlatform.canExecute stdenv.hostPlatform)
       [
