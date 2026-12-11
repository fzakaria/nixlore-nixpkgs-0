From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.plasma-mobile: fix default virtual keyboard path
Date: Fri, 11 Dec 2026 07:50:34 +0000
Message-ID: <600661.patch.c52f1c4b9ac1@nixpkgs.nixlore.dev>
In-Reply-To: <600661@nixpkgs.nixlore.dev>
References: <600661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600661/commits/c52f1c4b9ac11839ae646ecfd1f1b12fa039f911
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/plasma/plasma-mobile/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/kde/plasma/plasma-mobile/default.nix b/pkgs/kde/plasma/plasma-mobile/default.nix
index f0af2072c00a..f72eab819ffd 100644
--- a/pkgs/kde/plasma/plasma-mobile/default.nix
+++ b/pkgs/kde/plasma/plasma-mobile/default.nix
@@ -3,6 +3,7 @@
   pkg-config,
   qtsensors,
   qtwayland,
+  plasma-keyboard,
   plasma-workspace,
 }:
 mkKdeDerivation {
@@ -17,6 +18,13 @@ mkKdeDerivation {
   # FIXME: work around Qt 6.10 cmake API changes
   cmakeFlags = [ "-DQT_FIND_PRIVATE_MODULES=1" ];
 
+  postPatch = ''
+    # The mobile env manager writes this desktop file path into KWin's config.
+    substituteInPlace envmanager/config.h \
+      --replace-fail /usr/share/applications/org.kde.plasma.keyboard.desktop \
+        ${plasma-keyboard}/share/applications/org.kde.plasma.keyboard.desktop
+  '';
+
   postFixup = ''
     substituteInPlace "$out/share/wayland-sessions/plasma-mobile.desktop" \
       --replace-fail \
