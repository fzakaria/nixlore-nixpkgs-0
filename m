From: "J0schu" <joschu.dev@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] autorandr: use --replace-fail in substituteInPlace
Date: Sun, 18 Oct 2026 17:50:09 +0000
Message-ID: <575683.patch.89e44607a3d2@nixpkgs.nixlore.dev>
In-Reply-To: <575683@nixpkgs.nixlore.dev>
References: <575683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575683/commits/89e44607a3d21c6de558bdac464b19dded29bfaa
X-GitHub-Login: J0schu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autorandr/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/au/autorandr/package.nix b/pkgs/by-name/au/autorandr/package.nix
index 971e4d350802..1508c1726c61 100644
--- a/pkgs/by-name/au/autorandr/package.nix
+++ b/pkgs/by-name/au/autorandr/package.nix
@@ -30,8 +30,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   buildPhase = ''
     substituteInPlace autorandr.py \
-      --replace 'os.popen("xrandr' 'os.popen("${xrandr}/bin/xrandr' \
-      --replace '["xrandr"]' '["${xrandr}/bin/xrandr"]'
+      --replace-fail 'os.popen("xrandr' 'os.popen("${xrandr}/bin/xrandr' \
+      --replace-fail '["xrandr"]' '["${xrandr}/bin/xrandr"]'
   '';
 
   patches = [ ./0001-don-t-use-sys.executable.patch ];
@@ -64,7 +64,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
             SYSTEMD_UNIT_DIR=/lib/systemd/system \
             UDEV_RULES_DIR=/etc/udev/rules.d
           substituteInPlace $out/etc/udev/rules.d/40-monitor-hotplug.rules \
-            --replace /bin/systemctl "/run/current-system/systemd/bin/systemctl"
+            --replace-fail /bin/systemctl "/run/current-system/systemd/bin/systemctl"
         ''
       else
         ''
