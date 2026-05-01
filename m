From: "Eva Valentine" <stephanie.howanietz@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wluma: install bundled udev rule
Date: Fri, 01 May 2026 22:16:16 +0000
Message-ID: <515637.patch.d09515322f41@nixpkgs.nixlore.dev>
In-Reply-To: <515637@nixpkgs.nixlore.dev>
References: <515637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515637/commits/d09515322f41243e6b739584c1434cae24ae49ce
X-GitHub-Login: eva-val
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

90-wluma-backlight.rules patched in postPath, but doesnt copy into $out.
---
 pkgs/by-name/wl/wluma/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/wl/wluma/package.nix b/pkgs/by-name/wl/wluma/package.nix
index 5f63e9f77679..c2af54d693e8 100644
--- a/pkgs/by-name/wl/wluma/package.nix
+++ b/pkgs/by-name/wl/wluma/package.nix
@@ -51,6 +51,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   postInstall = ''
+    install -Dm644 -t $out/lib/udev/rules.d 90-wluma-backlight.rules
     wrapProgram $out/bin/wluma \
       --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ wayland ]}"
   '';
