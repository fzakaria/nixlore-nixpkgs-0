From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] haskellPackages.unix-time: add dependency on `pthreads` for windows
Date: Sun, 18 Jan 2026 00:24:09 +0000
Message-ID: <481185.patch.ba8adba7434b@nixpkgs.nixlore.dev>
In-Reply-To: <481185@nixpkgs.nixlore.dev>
References: <481185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481185/commits/ba8adba7434bc4605f60254f362adb52a4b5bf0e
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-windows.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-windows.nix b/pkgs/development/haskell-modules/configuration-windows.nix
index 41018680c21d..bec791e0e199 100644
--- a/pkgs/development/haskell-modules/configuration-windows.nix
+++ b/pkgs/development/haskell-modules/configuration-windows.nix
@@ -8,6 +8,8 @@ with haskellLib;
 
 (self: super: {
   # cabal2nix doesn't properly add dependencies conditional on os(windows)
+  unix-time = addBuildDepends [ pkgs.windows.pthreads ] super.unix-time;
+
   network = lib.pipe super.network [
     (addBuildDepends [ self.temporary ])
 
