From: "rebiz" <1296550727652610189+rebizzz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oo7-server: resolve aliases in set_locked
Date: Thu, 01 Oct 2026 06:37:33 +0000
Message-ID: <568907.patch.551c12f75017@nixpkgs.nixlore.dev>
In-Reply-To: <568907@nixpkgs.nixlore.dev>
References: <568907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568907/commits/551c12f75017f822a2a6be9095ccd5b045507459
X-GitHub-Login: rebizzz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolve collection aliases in set_locked so operations like Unlock/Lock on aliases such as /org/freedesktop/secrets/aliases/default find the underlying collection instead of warning that it does not exist.

Fetches backport patch from upstream PR (linux-credentials/oo7#585, commit 4671c6ac on main).
---
 pkgs/by-name/oo/oo7-server/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/oo/oo7-server/package.nix b/pkgs/by-name/oo/oo7-server/package.nix
index b6dd7cf7ff54..8d96f2a4ba42 100644
--- a/pkgs/by-name/oo/oo7-server/package.nix
+++ b/pkgs/by-name/oo/oo7-server/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  fetchpatch,
   cargo,
   meson,
   ninja,
@@ -18,6 +19,16 @@ stdenv.mkDerivation (finalAttrs: {
   sourceRoot = "${finalAttrs.src.name}/server";
   cargoRoot = "../";
 
+  patches = [
+    (fetchpatch {
+      name = "resolve-aliases-in-set_locked.patch";
+      url = "https://github.com/linux-credentials/oo7/pull/585.patch";
+      hash = "sha256-L2ZoNUFOJpEnkU44buks7Dje/U7FAS8Jz1d4OHs1Ot8=";
+    })
+  ];
+
+  patchFlags = [ "-p2" ];
+
   nativeBuildInputs = [
     pkg-config
     meson
