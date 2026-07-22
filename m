From: "dmkhitaryan" <davtot111@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flameshot: octou symlink attack fix
Date: Wed, 22 Jul 2026 16:08:19 +0000
Message-ID: <544600.patch.eca4de2ddc3a@nixpkgs.nixlore.dev>
In-Reply-To: <544600@nixpkgs.nixlore.dev>
References: <544600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544600/commits/eca4de2ddc3a6c8f64280f15970d38a884ff43d8
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: master already has Flameshot 14, while release-26.05 still has 13.3.0 and requires a targeted patch.
---
 pkgs/by-name/fl/flameshot/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/fl/flameshot/package.nix b/pkgs/by-name/fl/flameshot/package.nix
index 7ae09fd008df..a3366d869aa4 100644
--- a/pkgs/by-name/fl/flameshot/package.nix
+++ b/pkgs/by-name/fl/flameshot/package.nix
@@ -12,6 +12,7 @@
   nix-update-script,
   enableWlrSupport ? !stdenv.hostPlatform.isDarwin,
   enableMonochromeIcon ? false,
+  fetchpatch,
   wrapGAppsHook3,
 }:
 
@@ -48,6 +49,11 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     ./load-missing-deps.patch
     ./macos-build.patch
+    (fetchpatch {
+      name = "CVE-2026-62294.patch";
+      url = "https://github.com/flameshot-org/flameshot/commit/936716b8d8b7052be461c3d5e2f88492b6eb3b96.patch";
+      hash = "sha256-bhJ6fQJXkRoUME8juj6/8bQAO5V50tJfV0wcJfIoPg0=";
+    })
   ];
 
   nativeBuildInputs = [
