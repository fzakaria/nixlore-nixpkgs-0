From: "Zachary Arnaise" <121795280+zacharyarnaise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wluma: install udev rule + user service
Date: Wed, 02 Dec 2026 09:13:14 +0000
Message-ID: <596513.patch.b09e4154e853@nixpkgs.nixlore.dev>
In-Reply-To: <596513@nixpkgs.nixlore.dev>
References: <596513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596513/commits/b09e4154e85388e11e559343d897ced716d749dc
X-GitHub-Login: zacharyarnaise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wluma/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/wl/wluma/package.nix b/pkgs/by-name/wl/wluma/package.nix
index 659cd3067ba4..2d6d6455b40e 100644
--- a/pkgs/by-name/wl/wluma/package.nix
+++ b/pkgs/by-name/wl/wluma/package.nix
@@ -51,6 +51,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   postInstall = ''
+    install -Dm644 90-wluma-backlight.rules -t $out/lib/udev/rules.d
+    install -Dm644 wluma.service -t $out/lib/systemd/user
+
     wrapProgram $out/bin/wluma \
       --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ wayland ]}"
   '';
