From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] haskellPackages.http-client: add dependency on `safe` for windows
Date: Sun, 18 Jan 2026 00:24:11 +0000
Message-ID: <481185.patch.35dd3a3a2a29@nixpkgs.nixlore.dev>
In-Reply-To: <481185@nixpkgs.nixlore.dev>
References: <481185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481185/commits/35dd3a3a2a294d5a51a7920c3db39b74224792d6
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-windows.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-windows.nix b/pkgs/development/haskell-modules/configuration-windows.nix
index bec791e0e199..7d5952bc6dee 100644
--- a/pkgs/development/haskell-modules/configuration-windows.nix
+++ b/pkgs/development/haskell-modules/configuration-windows.nix
@@ -8,6 +8,8 @@ with haskellLib;
 
 (self: super: {
   # cabal2nix doesn't properly add dependencies conditional on os(windows)
+  http-client = addBuildDepends [ self.safe ] super.http-client;
+
   unix-time = addBuildDepends [ pkgs.windows.pthreads ] super.unix-time;
 
   network = lib.pipe super.network [
