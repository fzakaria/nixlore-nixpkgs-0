From: "Eric Wolf" <robo-eric@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] acl: add note to build `nixosTests.acl` when updating
Date: Tue, 10 Nov 2026 21:11:27 +0000
Message-ID: <586406.patch.d116ac90eec9@nixpkgs.nixlore.dev>
In-Reply-To: <586406@nixpkgs.nixlore.dev>
References: <586406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586406/commits/d116ac90eec96a3a0165d8865be340e0c0fd0c19
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Making it part of `passthru.tests` resulted in errors.
---
 pkgs/development/libraries/acl/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/acl/default.nix b/pkgs/development/libraries/acl/default.nix
index 75934d780a90..4fbd4f00901e 100644
--- a/pkgs/development/libraries/acl/default.nix
+++ b/pkgs/development/libraries/acl/default.nix
@@ -13,6 +13,9 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "acl";
+
+  # Note: while not part of passthru.tests because doing so resulted in errors,
+  # consider building nixosTests.acl when updating to run the tests
   version = "2.4.0";
 
   src = fetchurl {
