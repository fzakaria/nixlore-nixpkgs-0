From: "Eric Wolf" <robo-eric@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] acl: add note to build `nixosTests.acl` when updating
Date: Sun, 15 Nov 2026 18:51:27 +0000
Message-ID: <588700.patch.2f72eb99b96a@nixpkgs.nixlore.dev>
In-Reply-To: <588700@nixpkgs.nixlore.dev>
References: <588700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588700/commits/2f72eb99b96a4647019dcb221d5605a3d9d169de
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Making it part of `passthru.tests` resulted in errors.

(cherry picked from commit d116ac90eec96a3a0165d8865be340e0c0fd0c19)
---
 pkgs/development/libraries/acl/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/acl/default.nix b/pkgs/development/libraries/acl/default.nix
index 99b12db67122..19ab5b12849d 100644
--- a/pkgs/development/libraries/acl/default.nix
+++ b/pkgs/development/libraries/acl/default.nix
@@ -13,6 +13,9 @@
 
 stdenv.mkDerivation rec {
   pname = "acl";
+
+  # Note: while not part of passthru.tests because doing so resulted in errors,
+  # consider building nixosTests.acl when updating to run the tests
   version = "2.4.0";
 
   src = fetchurl {
