From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] haskellPackages.dlist: disable test suite broken with QC 2.17
Date: Sat, 21 Nov 2026 12:31:32 +0000
Message-ID: <591265.patch.5a9aca1e9f07@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/5a9aca1e9f070b614cfbfde873ccf1c9552679b4
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 42e092b69577..d142496e7316 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2891,6 +2891,9 @@ with haskellLib;
   optparse-applicative = doJailbreak super.optparse-applicative;
   # https://github.com/haskellari/strict/issues/52
   strict = doJailbreak super.strict;
+  # Fails to compile with QC 2.17
+  # https://github.com/spl/dlist/issues/132
+  dlist = dontCheck super.dlist;
 
   # Tests require docker
   testcontainers = dontCheck super.testcontainers;
