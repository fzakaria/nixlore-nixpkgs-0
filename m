From: "Eva Valentine" <stephanie.howanietz@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wluma: install bundled systemd user service
Date: Fri, 01 May 2026 22:16:17 +0000
Message-ID: <515637.patch.644b35d544af@nixpkgs.nixlore.dev>
In-Reply-To: <515637@nixpkgs.nixlore.dev>
References: <515637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515637/commits/644b35d544afdcf016283d7f980b8ef9c3885580
X-GitHub-Login: eva-val
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wluma/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/wl/wluma/package.nix b/pkgs/by-name/wl/wluma/package.nix
index c2af54d693e8..86fd57af3c32 100644
--- a/pkgs/by-name/wl/wluma/package.nix
+++ b/pkgs/by-name/wl/wluma/package.nix
@@ -52,6 +52,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   postInstall = ''
     install -Dm644 -t $out/lib/udev/rules.d 90-wluma-backlight.rules
+    install -Dm644 -t $out/lib/systemd/user wluma.service
     wrapProgram $out/bin/wluma \
       --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ wayland ]}"
   '';
