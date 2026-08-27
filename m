From: "Username404-59" <w.iron.zombie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hyprproxlock: fix tests
Date: Thu, 27 Aug 2026 22:54:46 +0000
Message-ID: <557192.patch.a52fa5891b76@nixpkgs.nixlore.dev>
In-Reply-To: <557192@nixpkgs.nixlore.dev>
References: <557192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557192/commits/a52fa5891b7669bf5051540e50d7ccc5276421a8
X-GitHub-Login: Username404-59
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprproxlock/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/hy/hyprproxlock/package.nix b/pkgs/by-name/hy/hyprproxlock/package.nix
index 6fb6c49d8d9c..09f7cc346b95 100644
--- a/pkgs/by-name/hy/hyprproxlock/package.nix
+++ b/pkgs/by-name/hy/hyprproxlock/package.nix
@@ -32,6 +32,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     dbus
   ];
 
+  preCheck = ''
+    patchShebangs --build tests/mocks
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
