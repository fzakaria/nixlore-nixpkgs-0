From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] lix: drop mdbook-linkcheck dependency
Date: Wed, 18 Feb 2026 11:39:41 +0000
Message-ID: <491741.patch.2790cfc4dabe@nixpkgs.nixlore.dev>
In-Reply-To: <491741@nixpkgs.nixlore.dev>
References: <491741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491741/commits/2790cfc4dabe5d2bc2a00074fb948a8cc1b2c9fc
X-GitHub-Login: Scandiravian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lix 2.93/2.94 still reference [output.linkcheck] in book.toml,
but mdbook-linkcheck2 installs as binary 'mdbook-linkcheck2'
which mdbook cannot discover via [output.linkcheck]. Substituting
mdbook-linkcheck2 would not work due to this binary name mismatch.

Dropping it entirely for now seems safe, lix upstream commented it out
in 54df89f601b3. And the build still passes.
---
 pkgs/tools/package-management/lix/common-lix.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/package-management/lix/common-lix.nix b/pkgs/tools/package-management/lix/common-lix.nix
index c111fb6e93d8..8fd3b27e3551 100644
--- a/pkgs/tools/package-management/lix/common-lix.nix
+++ b/pkgs/tools/package-management/lix/common-lix.nix
@@ -50,7 +50,6 @@ assert lib.assertMsg (
   lsof,
   mercurial,
   mdbook,
-  mdbook-linkcheck,
   nlohmann_json,
   ninja,
   openssl,
@@ -179,7 +178,6 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals enableDocumentation [
     (lib.getBin lowdown-unsandboxed)
     mdbook
-    mdbook-linkcheck
     doxygen
   ]
   ++ lib.optionals (hasDtraceSupport && withDtrace) [ systemtap-sdt ]
