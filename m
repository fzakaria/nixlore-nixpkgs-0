From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.breeze: put the menus back on a diet
Date: Fri, 21 Nov 2025 08:51:43 +0000
Message-ID: <463688.patch.a26dd0ace704@nixpkgs.nixlore.dev>
In-Reply-To: <463688@nixpkgs.nixlore.dev>
References: <463688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463688/commits/a26dd0ace7048f7373a7dc15571c30b239c600e4
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/plasma/breeze/default.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/kde/plasma/breeze/default.nix b/pkgs/kde/plasma/breeze/default.nix
index 1e6652164854..d714bb8e247d 100644
--- a/pkgs/kde/plasma/breeze/default.nix
+++ b/pkgs/kde/plasma/breeze/default.nix
@@ -3,10 +3,24 @@
   qtbase,
   qtsvg,
   libsForQt5,
+  fetchpatch,
 }:
 mkKdeDerivation {
   pname = "breeze";
 
+  # Fix extra thicc padding on menu items
+  # FIXME: remove in next update
+  patches = [
+    (fetchpatch {
+      url = "https://invent.kde.org/plasma/breeze/-/commit/4a8a46aba6b9e39bfb02c7f46933079b5a50eff5.diff";
+      hash = "sha256-ZzRMMwz3OihChywzQWBNv9rPcZI+IcXNVzoRuXTWt9c=";
+    })
+    (fetchpatch {
+      url = "https://invent.kde.org/plasma/breeze/-/commit/2cd5b37dad8f213aab4029b6d3b80ca7f159ea50.diff";
+      hash = "sha256-3pOJEH1H3o+U40K/mtKnruPsoA+vy+HrAa8vU5Oza6c=";
+    })
+  ];
+
   outputs = [
     "out"
     "dev"
