From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tests.haskell.shellFor: deprecate phases
Date: Tue, 19 Aug 2025 19:40:59 +0000
Message-ID: <435080.patch.ee450568eae0@nixpkgs.nixlore.dev>
In-Reply-To: <435080@nixpkgs.nixlore.dev>
References: <435080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435080/commits/ee450568eae00faf9ff3964555b27ef31a77295f
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/haskell/shellFor/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/test/haskell/shellFor/default.nix b/pkgs/test/haskell/shellFor/default.nix
index 87671f4bc798..e91649233c91 100644
--- a/pkgs/test/haskell/shellFor/default.nix
+++ b/pkgs/test/haskell/shellFor/default.nix
@@ -16,11 +16,6 @@
   # `extraDependencies` that are not in the closure of `packages`.
   extraDependencies = p: { libraryHaskellDepends = [ p.conduit ]; };
   nativeBuildInputs = [ cabal-install ];
-  phases = [
-    "unpackPhase"
-    "buildPhase"
-    "installPhase"
-  ];
   unpackPhase = ''
     sourceRoot=$(pwd)/scratch
     mkdir -p "$sourceRoot"
