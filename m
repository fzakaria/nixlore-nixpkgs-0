From: "Talles Coelho" <talles.hoc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vial: restrict hidraw access to Vial devices
Date: Wed, 23 Sep 2026 00:09:59 +0000
Message-ID: <566044.patch.56c09a1caf66@nixpkgs.nixlore.dev>
In-Reply-To: <566044@nixpkgs.nixlore.dev>
References: <566044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566044/commits/56c09a1caf66b8bad62b30d6c20f002d1e319714
X-GitHub-Login: tallesCoelho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vial/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/vial/package.nix b/pkgs/by-name/vi/vial/package.nix
index 14ec5a47f17c..b8e4658eef93 100644
--- a/pkgs/by-name/vi/vial/package.nix
+++ b/pkgs/by-name/vi/vial/package.nix
@@ -21,8 +21,9 @@ appimageTools.wrapType2 {
     install -m 444 -D ${appimageContents}/${pname}.desktop -t $out/share/applications
     cp -r ${appimageContents}/usr/share/icons $out/share
 
-    mkdir -p $out/etc/udev/rules.d/ # https://get.vial.today/getting-started/linux-udev.html
-    echo 'KERNEL=="hidraw*", SUBSYSTEM=="hidraw", MODE="0666", TAG+="uaccess", TAG+="udev-acl"' > $out/etc/udev/rules.d/92-viia.rules
+    mkdir -p $out/etc/udev/rules.d/
+    # https://get.vial.today/manual/linux-udev.html#universal-vial-udev-rule
+    echo 'KERNEL=="hidraw*", SUBSYSTEM=="hidraw", ATTRS{serial}=="*vial:f64c2b3c*", MODE="0600", TAG+="uaccess", TAG+="udev-acl"' > $out/etc/udev/rules.d/59-vial.rules
   '';
 
   meta = {
