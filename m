From: =?utf-8?q?Manuel_B=C3=A4renz?= <mbaerenz@heilmannsoftware.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] haskellPackages.monad-schedule: Remove turion as maintainer, comment as unmaintained
Date: Sun, 17 May 2026 14:02:50 +0000
Message-ID: <521260.patch.dbb43d1da694@nixpkgs.nixlore.dev>
In-Reply-To: <521260@nixpkgs.nixlore.dev>
References: <521260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521260/commits/dbb43d1da694fe7dd9df3cda6408e8eea8d097b1
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix   | 6 ++----
 .../haskell-modules/configuration-hackage2nix/main.yaml     | 1 -
 2 files changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 933ddc04a28a..7e202e244304 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2958,10 +2958,8 @@ with haskellLib;
   # once a release/Hackage revision with the relaxed bound reaches nixpkgs.
   automaton = dontCheck super.automaton;
 
-  # Test suite has a too-strict bound QuickCheck <2.16, but nightly ships 2.16.
-  # Bound bumped upstream in https://github.com/turion/rhine/pull/449; drop this
-  # once a release/Hackage revision with the relaxed bound reaches nixpkgs.
-  monad-schedule = dontCheck super.monad-schedule;
+  # Not maintained anymore, but still builds
+  monad-schedule = dontCheck (doJailbreak super.monad-schedule);
 
   # Test suite has a too-strict bound QuickCheck <2.16, but nightly ships 2.16.
   # Bound bumped upstream in https://github.com/turion/rhine/pull/449; drop this
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index d145018fb93c..abb053f3af4a 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -662,7 +662,6 @@ package-maintainers:
     - finite-typelits
     - has-transformers
     - monad-bayes
-    - monad-schedule
     - pulse-simple
     - openapi3-code-generator
     - rhine
