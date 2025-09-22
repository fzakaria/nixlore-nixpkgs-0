From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] haskellPackages.cryptonite:let krank ignore issue reference in patch
Date: Mon, 22 Sep 2025 12:32:55 +0000
Message-ID: <445213.patch.0538dd63b869@nixpkgs.nixlore.dev>
In-Reply-To: <445213@nixpkgs.nixlore.dev>
References: <445213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445213/commits/0538dd63b869e9c8179c330558e32307653387ee
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream issue reports closed state because the repository is
abandoned.
---
 .../haskell-modules/patches/cryptonite-remove-argon2.patch    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/patches/cryptonite-remove-argon2.patch b/pkgs/development/haskell-modules/patches/cryptonite-remove-argon2.patch
index 1d571b61e532..8b281cd1f698 100644
--- a/pkgs/development/haskell-modules/patches/cryptonite-remove-argon2.patch
+++ b/pkgs/development/haskell-modules/patches/cryptonite-remove-argon2.patch
@@ -23,7 +23,7 @@ index 044ba00..31dc6f1 100644
  
  hash :: (ByteArrayAccess password, ByteArrayAccess salt, ByteArray out)
 -     => Options
-+     => [Proxy "cryptonite:Crypto.KDF.Argon2.hash is known to be broken on this architecture. See https://github.com/haskell-crypto/cryptonite/issues/360"]
++     => [Proxy "cryptonite:Crypto.KDF.Argon2.hash is known to be broken on this architecture. See https://github.com/haskell-crypto/cryptonite/issues/360"] -- abandoned project, krank:ignore-line
       -> password
       -> salt
       -> Int
@@ -50,7 +50,7 @@ index 044ba00..31dc6f1 100644
 -  where
 -    saltLen = B.length salt
 -    passwordLen = B.length password
-+hash options password salt outLen = error "cryptonite:Crypto.KDF.Argon2.hash is known to be broken on this architecture. See https://github.com/haskell-crypto/cryptonite/issues/360"
++hash options password salt outLen = error "cryptonite:Crypto.KDF.Argon2.hash is known to be broken on this architecture. See https://github.com/haskell-crypto/cryptonite/issues/360" -- abandoned project, krank:ignore-line
  
  data Pass
  data Salt
