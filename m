From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprland: fix eval failure on darwin
Date: Sun, 20 Jul 2025 12:20:18 +0000
Message-ID: <426908.patch.321430385fb3@nixpkgs.nixlore.dev>
In-Reply-To: <426908@nixpkgs.nixlore.dev>
References: <426908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426908/commits/321430385fb368d3f521cda167ee539e239b701d
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin is not a supported platform, but the `meta.platform` check never
kicks in. That's because there is a `throw` in `useMoldLinker`
triggering for darwin. This, among many others, causes CI to require
hacky workarounds for evaluation.

By not adding this for darwin, eval up to `meta.platforms` will succeed
and the package then be filtered out correctly.
---
 pkgs/by-name/hy/hyprland/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/hy/hyprland/package.nix b/pkgs/by-name/hy/hyprland/package.nix
index 95cf03e4f21e..d6dc8eb402bd 100644
--- a/pkgs/by-name/hy/hyprland/package.nix
+++ b/pkgs/by-name/hy/hyprland/package.nix
@@ -73,7 +73,9 @@ let
 
   # possibility to add more adapters in the future, such as keepDebugInfo,
   # which would be controlled by the `debug` flag
-  adapters = [
+  # Condition on darwin to avoid breaking eval for darwin in CI,
+  # even though darwin is not supported anyway.
+  adapters = lib.optionals (!stdenv.targetPlatform.isDarwin) [
     stdenvAdapters.useMoldLinker
   ];
 
