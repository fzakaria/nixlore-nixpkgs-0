From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/27] setup-hooks/wrap-gapps-hook: remove assertMsg usage
Date: Tue, 26 May 2026 18:28:45 +0000
Message-ID: <524535.patch.a070adc9c827@nixpkgs.nixlore.dev>
In-Reply-To: <524535@nixpkgs.nixlore.dev>
References: <524535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524535/commits/a070adc9c82733db795dbfe2b3949065f90993ad
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/wrap-gapps-hook/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/setup-hooks/wrap-gapps-hook/default.nix b/pkgs/build-support/setup-hooks/wrap-gapps-hook/default.nix
index 3f29c77e0575..73c2782cfe07 100644
--- a/pkgs/build-support/setup-hooks/wrap-gapps-hook/default.nix
+++ b/pkgs/build-support/setup-hooks/wrap-gapps-hook/default.nix
@@ -30,7 +30,7 @@ makeSetupHook {
   # depsTargetTargetPropagated will essentially be buildInputs when wrapGAppsHook3 is placed into nativeBuildInputs
   # the librsvg and gtk3 above should be removed but kept to not break anything that implicitly depended on its binaries
   depsTargetTargetPropagated =
-    assert (lib.assertMsg (!targetPackages ? raw) "wrapGAppsHook3 must be in nativeBuildInputs");
+    assert (!targetPackages ? raw || throw "wrapGAppsHook3 must be in nativeBuildInputs");
     lib.optionals isGraphical [
       # librsvg provides a module for gdk-pixbuf to allow rendering
       # SVG icons. Most icon themes are SVG-based and so are some
