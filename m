From: "Kajus Naujokaitis" <kajus.naujokaitis@unikie.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] networkmanagerapplet: disable autostart in COSMIC DE
Date: Tue, 07 Oct 2025 09:16:38 +0000
Message-ID: <449426.patch.ab69ad70eb57@nixpkgs.nixlore.dev>
In-Reply-To: <449426@nixpkgs.nixlore.dev>
References: <449426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449426/commits/ab69ad70eb57045bf138dd6f5f14be2e6726fa20
X-GitHub-Login: kajusnau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/networkmanagerapplet/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ne/networkmanagerapplet/package.nix b/pkgs/by-name/ne/networkmanagerapplet/package.nix
index 252a54c71b3e..98de9077f661 100644
--- a/pkgs/by-name/ne/networkmanagerapplet/package.nix
+++ b/pkgs/by-name/ne/networkmanagerapplet/package.nix
@@ -73,6 +73,10 @@ stdenv.mkDerivation rec {
   postPatch = ''
     chmod +x meson_post_install.py # patchShebangs requires executable file
     patchShebangs meson_post_install.py
+
+    # Prevent applet from autostarting in COSMIC, which has its own built-in network applet
+    substituteInPlace nm-applet.desktop.in \
+      --replace-fail "NotShowIn=KDE;GNOME;" "NotShowIn=KDE;GNOME;COSMIC;"
   '';
 
   passthru = {
