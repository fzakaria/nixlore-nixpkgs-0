From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/51] python3Packages.asyncssh: nettle -> nettle_4
Date: Mon, 07 Dec 2026 22:58:17 +0000
Message-ID: <598990.patch.8da43cccae9a@nixpkgs.nixlore.dev>
In-Reply-To: <598990@nixpkgs.nixlore.dev>
References: <598990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598990/commits/8da43cccae9a700887be170b6295a57726e07f14
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream only looks for the so-name [1], which we can satisfy.

[1] https://github.com/ronf/asyncssh/blob/7bd1bcb5d876f8f5a5635f34f3e57fd48329b10b/asyncssh/crypto/umac.py#L142
---
 pkgs/development/python-modules/asyncssh/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/asyncssh/default.nix b/pkgs/development/python-modules/asyncssh/default.nix
index b2f52026e404..5b3652ce2ae4 100644
--- a/pkgs/development/python-modules/asyncssh/default.nix
+++ b/pkgs/development/python-modules/asyncssh/default.nix
@@ -9,7 +9,7 @@
   ifaddr,
   libnacl,
   libsodium,
-  nettle,
+  nettle_4,
   openssh,
   openssl,
   pyopenssl,
@@ -34,7 +34,7 @@ buildPythonPackage rec {
 
   dependencies = [
     cryptography
-    nettle
+    nettle_4
     typing-extensions
   ];
 
