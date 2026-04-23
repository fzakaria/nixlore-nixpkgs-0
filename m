From: "Haonan Chen" <chn@chn.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typora: fix wayland support
Date: Thu, 23 Apr 2026 14:43:10 +0000
Message-ID: <512797.patch.e109a9674977@nixpkgs.nixlore.dev>
In-Reply-To: <512797@nixpkgs.nixlore.dev>
References: <512797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512797/commits/e109a96749772e60527a3521fda77b59bd81e2da
X-GitHub-Login: CHN-beta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typora/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ty/typora/package.nix b/pkgs/by-name/ty/typora/package.nix
index ac2fb3873462..32efc5e68eaf 100644
--- a/pkgs/by-name/ty/typora/package.nix
+++ b/pkgs/by-name/ty/typora/package.nix
@@ -133,6 +133,7 @@ else
       sed -i '/Change Log/d' "$out/share/applications/typora.desktop"
 
       makeShellWrapper $out/opt/typora/Typora $out/bin/typora \
+        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true --wayland-text-input-version=3}}" \
         --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libGL ]}"
 
       runHook postInstall
