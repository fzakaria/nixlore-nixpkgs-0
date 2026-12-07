From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/51] python3Packages.johnnycanencrypt: pin to nettle_3
Date: Mon, 07 Dec 2026 22:58:07 +0000
Message-ID: <598990.patch.6a445468e8c8@nixpkgs.nixlore.dev>
In-Reply-To: <598990@nixpkgs.nixlore.dev>
References: <598990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598990/commits/6a445468e8c8d645887c1cc9b5191c223829faca
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/johnnycanencrypt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/johnnycanencrypt/default.nix b/pkgs/development/python-modules/johnnycanencrypt/default.nix
index 17348ed902ac..8fd0b2fcc434 100644
--- a/pkgs/development/python-modules/johnnycanencrypt/default.nix
+++ b/pkgs/development/python-modules/johnnycanencrypt/default.nix
@@ -5,7 +5,7 @@
   fetchFromGitHub,
   httpx,
   libiconv,
-  nettle,
+  nettle_3,
   pcsclite,
   pkg-config,
   pytestCheckHook,
@@ -47,7 +47,7 @@ buildPythonPackage rec {
   ]);
 
   buildInputs = [
-    nettle
+    nettle_3 # needed for sequoia-openpgp crate, which uses nettle backend by default and does not yet support nettle 4.x
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ pcsclite ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
