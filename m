From: "NAHO" <90870942+trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lixPackageSets.git: revert removal of builtins prefixes in patch
Date: Tue, 30 Sep 2025 07:16:15 +0000
Message-ID: <447404.patch.3b97761aa798@nixpkgs.nixlore.dev>
In-Reply-To: <447404@nixpkgs.nixlore.dev>
References: <447404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447404/commits/3b97761aa798401b34908ed42d8f224ee80a1e84
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/lix/revert-toml11-bump.patch | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/package-management/lix/revert-toml11-bump.patch b/pkgs/tools/package-management/lix/revert-toml11-bump.patch
index 7b37d7060c1c..97bb2d4ed0a8 100644
--- a/pkgs/tools/package-management/lix/revert-toml11-bump.patch
+++ b/pkgs/tools/package-management/lix/revert-toml11-bump.patch
@@ -16,7 +16,7 @@ index 1522213cb4..0000000000
 -version aligns with the [TOML v1.0.0 specification’s
 -requirement](https://toml.io/en/v1.0.0#integer) to reject integer
 -literals that cannot be losslessly parsed. This means that code like
--`fromTOML "v=0x8000000000000000"` will now produce an error
+-`builtins.fromTOML "v=0x8000000000000000"` will now produce an error
 -rather than silently saturating the integer result.
 diff --git a/lix/libexpr/primops/fromTOML.cc b/lix/libexpr/primops/fromTOML.cc
 index 9d4b5e6abf..3e26773eac 100644
@@ -147,7 +147,7 @@ index 0c90e85edf..0000000000
 -error:
 -       … while calling the 'fromTOML' builtin
 -         at /pwd/in.nix:1:1:
--            1| fromTOML ''attr = 9223372036854775808''
+-            1| builtins.fromTOML ''attr = 9223372036854775808''
 -             | ^
 -            2|
 -
@@ -166,7 +166,7 @@ index a287e18655..0000000000
 -error:
 -       … while calling the 'fromTOML' builtin
 -         at /pwd/in.nix:1:1:
--            1| fromTOML ''attr = -9223372036854775809''
+-            1| builtins.fromTOML ''attr = -9223372036854775809''
 -             | ^
 -            2|
 -
