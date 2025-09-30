From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/61] drawterm: use default SDK on Darwin (14.4)
Date: Tue, 30 Sep 2025 01:45:12 +0000
Message-ID: <447364.patch.20e89e336ebc@nixpkgs.nixlore.dev>
In-Reply-To: <447364@nixpkgs.nixlore.dev>
References: <447364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447364/commits/20e89e336ebc3ffca4abdd59e01cc387c133f717
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drawterm/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/dr/drawterm/package.nix b/pkgs/by-name/dr/drawterm/package.nix
index ea7893024b3c..4e1411206978 100644
--- a/pkgs/by-name/dr/drawterm/package.nix
+++ b/pkgs/by-name/dr/drawterm/package.nix
@@ -5,7 +5,6 @@
   unstableGitUpdater,
   installShellFiles,
   makeWrapper,
-  apple-sdk_13,
   xorg,
   pkg-config,
   wayland-scanner,
@@ -54,8 +53,7 @@ stdenv.mkDerivation {
     ++ lib.optionals withXorg [
       xorg.libX11
       xorg.libXt
-    ]
-    ++ lib.optional stdenv.hostPlatform.isDarwin apple-sdk_13;
+    ];
 
   makeFlags =
     lib.optional withWayland "CONF=linux"
