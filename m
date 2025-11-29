From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/21] haskell.packages.ghc94.hlint: pin to 3.8
Date: Sat, 29 Nov 2025 12:54:01 +0000
Message-ID: <466256.patch.9765dc0ca085@nixpkgs.nixlore.dev>
In-Reply-To: <466256@nixpkgs.nixlore.dev>
References: <466256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466256/commits/9765dc0ca0856662fbfb93dc84f5a3e4f8bc8cc6
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We use the same version for GHC 9.6 and GHC 9.8, so it's no additional
effort to pin here as well. This pin was lost when turning HLS into a
throw.

(cherry picked from commit d2f9817e5630295cd3fad9a586c5771c6cef61ca)
---
 pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
index 4c9eb935a7b2..97c95ebfb10a 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
@@ -145,6 +145,8 @@ self: super: {
       "haskell-language-server has dropped support for ghc 9.4 in version 2.12.0.0, please use a newer ghc version or an older nixpkgs"
       (markBroken super.haskell-language-server);
 
+  hlint = doDistribute self.hlint_3_8;
+
   # directory-ospath-streaming requires the ospath API in core packages
   # filepath, directory and unix.
   stan = super.stan.override {
