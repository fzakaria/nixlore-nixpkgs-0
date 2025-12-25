From: "Mihai Fufezan" <mihai@fufexan.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] hyprland: install hyprland-uwsm.desktop when systemd is available
Date: Thu, 25 Dec 2025 18:21:47 +0000
Message-ID: <474174.patch.363918b16457@nixpkgs.nixlore.dev>
In-Reply-To: <474174@nixpkgs.nixlore.dev>
References: <474174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474174/commits/363918b16457f3f6accb76f7da3fc36758509788
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprland/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/hy/hyprland/package.nix b/pkgs/by-name/hy/hyprland/package.nix
index dfd0a3eae580..0dbc8b901d3e 100644
--- a/pkgs/by-name/hy/hyprland/package.nix
+++ b/pkgs/by-name/hy/hyprland/package.nix
@@ -194,7 +194,7 @@ customStdenv.mkDerivation (finalAttrs: {
     "NO_XWAYLAND" = !enableXWayland;
     "NO_SYSTEMD" = !withSystemd;
     "CMAKE_DISABLE_PRECOMPILE_HEADERS" = true;
-    "NO_UWSM" = true;
+    "NO_UWSM" = !withSystemd;
     "NO_HYPRPM" = true;
     "TRACY_ENABLE" = false;
   };
