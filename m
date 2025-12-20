From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/javascript: clarify `pnpm.override` x cross-compilation
Date: Sat, 20 Dec 2025 05:37:25 +0000
Message-ID: <472622.patch.b220855171d1@nixpkgs.nixlore.dev>
In-Reply-To: <472622@nixpkgs.nixlore.dev>
References: <472622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472622/commits/b220855171d1c8d282c3edc364f2a388fd14de5a
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/javascript.section.md | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
index 3af4d1d86099..1b0b48f9bf1a 100644
--- a/doc/languages-frameworks/javascript.section.md
+++ b/doc/languages-frameworks/javascript.section.md
@@ -364,8 +364,6 @@ stdenv.mkDerivation (finalAttrs: {
 
 It is highly recommended to use a pinned version of pnpm (i.e., `pnpm_9` or `pnpm_10`), to increase future reproducibility. It might also be required to use an older version if the package needs support for a certain lock file version. To do so, you can pass the `pnpm` argument to `fetchPnpmDeps` and override the `pnpm` arg in `pnpmConfigHook`. Here are the changes in the example above to use a pinned pnpm version:
 
-<!-- TODO: Does splicing still work when overriding in nativeBuildInputs here? -->
-
 ```diff
  {
    fetchPnpmDeps,
@@ -376,9 +374,9 @@ It is highly recommended to use a pinned version of pnpm (i.e., `pnpm_9` or `pnp
    stdenv,
  }:
 +let
-+  # Optionally override pnpm to use a custom nodejs version
++  # If necessary, override pnpm to use a custom nodejs version
 +  # Make sure that the same nodejs version is referenced in nativeBuildInputs
-+  # pnpm = pnpm_10.override { nodejs = nodejs_20; };
++  # pnpm = buildPackages.pnpm_10.override { nodejs = buildPackages.nodejs_20; };
 +in
  stdenv.mkDerivation (finalAttrs: {
    pname = "foo";
