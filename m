From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nix: drop mdbook-linkcheck dependency
Date: Wed, 18 Feb 2026 11:39:39 +0000
Message-ID: <491741.patch.95578b12ec89@nixpkgs.nixlore.dev>
In-Reply-To: <491741@nixpkgs.nixlore.dev>
References: <491741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491741/commits/95578b12ec89daf1171668174d65cc26f1bba84a
X-GitHub-Login: Scandiravian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream nix removed mdbook-linkcheck in commit 2636f50dd4. The
mdbook-0.5-support patches applied to nix 2.28 and 2.30 already
remove [output.linkcheck] from book.toml.in, so no linkcheck
binary is needed on PATH.
---
 pkgs/tools/package-management/nix/common-meson.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/package-management/nix/common-meson.nix b/pkgs/tools/package-management/nix/common-meson.nix
index 1524571859eb..4a5b765a4131 100644
--- a/pkgs/tools/package-management/nix/common-meson.nix
+++ b/pkgs/tools/package-management/nix/common-meson.nix
@@ -45,7 +45,6 @@ assert (hash == null) -> (src != null);
   meson,
   ninja,
   mdbook,
-  mdbook-linkcheck,
   nlohmann_json,
   nixosTests,
   openssl,
@@ -116,7 +115,6 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals enableDocumentation [
     (lib.getBin lowdown-unsandboxed)
     mdbook
-    mdbook-linkcheck
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     util-linuxMinimal
