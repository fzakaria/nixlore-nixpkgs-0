From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsForQt5.kwayland: cherry-pick patch to fix build with latest libdrm
Date: Thu, 15 Jan 2026 09:54:26 +0000
Message-ID: <480313.patch.89e272dacdd0@nixpkgs.nixlore.dev>
In-Reply-To: <480313@nixpkgs.nixlore.dev>
References: <480313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480313/commits/89e272dacdd0203fe2ff4f2eb62e784d4a50816d
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/kde-frameworks/kwayland.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/libraries/kde-frameworks/kwayland.nix b/pkgs/development/libraries/kde-frameworks/kwayland.nix
index 09510db88d63..014ee813cfbd 100644
--- a/pkgs/development/libraries/kde-frameworks/kwayland.nix
+++ b/pkgs/development/libraries/kde-frameworks/kwayland.nix
@@ -8,10 +8,19 @@
   qtbase,
   wayland,
   wayland-protocols,
+  fetchpatch,
 }:
 
 mkDerivation {
   pname = "kwayland";
+
+  patches = [
+    (fetchpatch {
+      url = "https://invent.kde.org/plasma/kwayland/-/commit/0954a179d4ef72597efea44a91071eb9a55a385f.diff";
+      hash = "sha256-TB9ZIYV58E41rA8mP5MXjIKZUOdH/rZfOYsgUlV+QLk=";
+    })
+  ];
+
   nativeBuildInputs = [
     extra-cmake-modules
     wayland-scanner
