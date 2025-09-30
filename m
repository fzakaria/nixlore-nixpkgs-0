From: "NAHO" <90870942+trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pkgs: add builtins prefixes for prelude functions to improve clarity
Date: Tue, 30 Sep 2025 07:16:16 +0000
Message-ID: <447404.patch.8052c76154ee@nixpkgs.nixlore.dev>
In-Reply-To: <447404@nixpkgs.nixlore.dev>
References: <447404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447404/commits/8052c76154ee922caff2532fe0e7e866be946e67
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/src-only/default.nix             | 4 ++--
 pkgs/development/interpreters/ruby/ruby-version.nix | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/src-only/default.nix b/pkgs/build-support/src-only/default.nix
index dfd82df54b71..b732c6156041 100644
--- a/pkgs/build-support/src-only/default.nix
+++ b/pkgs/build-support/src-only/default.nix
@@ -60,9 +60,9 @@ in
 # If we are passed a derivation (based on stdenv*), we can use overrideAttrs to
 # update the arguments to mkDerivation. This gives us the proper awareness of
 # what arguments were effectively passed *to* mkDerivation as opposed to
-# derivation (by mkDerivation). For example, stdenv.mkDerivation
+# builtins.derivation (by mkDerivation). For example, stdenv.mkDerivation
 # accepts an `env` attribute set which is postprocessed before being passed to
-# derivation. This can lead to evaluation failures, if we assume
+# builtins.derivation. This can lead to evaluation failures, if we assume
 # that drvAttrs is equivalent to the arguments passed to mkDerivation.
 # See https://github.com/NixOS/nixpkgs/issues/269539.
 if lib.isDerivation attrs && attrs ? overrideAttrs then
diff --git a/pkgs/development/interpreters/ruby/ruby-version.nix b/pkgs/development/interpreters/ruby/ruby-version.nix
index 68db535d5857..8b8bebc9ec42 100644
--- a/pkgs/development/interpreters/ruby/ruby-version.nix
+++ b/pkgs/development/interpreters/ruby/ruby-version.nix
@@ -76,7 +76,7 @@ let
       else
         base;
 
-    # Implements the toString interface.
+    # Implements the builtins.toString interface.
     __toString =
       self:
       self.majMinTiny
