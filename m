From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] sdl3: fix testprocess async exec failure on aarch64
Date: Sun, 05 Jul 2026 10:41:48 +0000
Message-ID: <538641.patch.2e80916977b0@nixpkgs.nixlore.dev>
In-Reply-To: <538641@nixpkgs.nixlore.dev>
References: <538641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538641/commits/2e80916977b0c0db0abc21646ceca8a81006cfee
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of upstream SDL PR #15938 (commit 81b32d62839f) which handles the case where SDL_CreateProcess does not detect a missing executable synchronously but instead returns a process whose SDL_WaitProcess reports the failure through a non-zero exit code.

On aarch64 QEMU-user under the Nix sandbox, the testprocess test was failing because it only checked the synchronous failure path. The patch accepts both paths so the test passes everywhere.

https://github.com/libsdl-org/SDL/pull/15938

Assisted-by: DeepSeek-V4-Flash
---
 pkgs/by-name/sd/sdl3/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/sd/sdl3/package.nix b/pkgs/by-name/sd/sdl3/package.nix
index f5814d3f91b8..192ea6d9eed8 100644
--- a/pkgs/by-name/sd/sdl3/package.nix
+++ b/pkgs/by-name/sd/sdl3/package.nix
@@ -6,6 +6,7 @@
   cmake,
   dbus,
   fetchFromGitHub,
+  fetchpatch,
   ibusMinimal,
   installShellFiles,
   libGL,
@@ -86,6 +87,17 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-6Dph2eLiJUmpQzPWe8EuY5LrWhrFwde2f2dwfgCcWNw=";
   };
 
+  patches = [
+    # testprocess: handle asynchronous exec failure for missing executables.
+    # On aarch64 QEMU-user under Nix sandbox, SDL_CreateProcess may return a
+    # process instead of failing synchronously.  Accept both paths.
+    # Merged upstream at https://github.com/libsdl-org/SDL/pull/15938
+    (fetchpatch {
+      url = "https://github.com/libsdl-org/SDL/commit/81b32d62839f311a4965cd7e61521197d00cb11a.patch";
+      hash = "sha256-EBggUSv7viUygwhabnu3wRBdRjuLZaHRGwlvw6UKLVw=";
+    })
+  ];
+
   postPatch =
     lib.optionalString (finalAttrs.finalPackage.doCheck) ''
       # Tests timeout on Darwin
