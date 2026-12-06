From: "Maxime Brunet" <max@brnt.mx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blueman: Fix CloseRFCOMM method
Date: Sun, 06 Dec 2026 23:50:08 +0000
Message-ID: <598510.patch.cd12ee8114d7@nixpkgs.nixlore.dev>
In-Reply-To: <598510@nixpkgs.nixlore.dev>
References: <598510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598510/commits/cd12ee8114d7bd36c7c77f2f1087059bcdc87879
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blueman/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bl/blueman/package.nix b/pkgs/by-name/bl/blueman/package.nix
index 9a3eeae334e4..98d28b44f499 100644
--- a/pkgs/by-name/bl/blueman/package.nix
+++ b/pkgs/by-name/bl/blueman/package.nix
@@ -56,7 +56,15 @@ stdenv.mkDerivation rec {
   ++ pythonPath
   ++ lib.optional withPulseAudio libpulseaudio;
 
-  postPatch = lib.optionalString withPulseAudio ''
+  postPatch = ''
+    substituteInPlace apps/blueman-mechanism.in \
+      --replace-fail 'os.environ["PATH"] = "/usr/bin:/bin:/usr/sbin:/sbin"' ""
+
+    substituteInPlace blueman/plugins/mechanism/Rfcomm.py \
+      --replace-fail 'if f"blueman-rfcomm-watcher /dev/rfcomm{port_id:d}" in cmdline:' \
+                     'if f"/dev/rfcomm{port_id:d}" in cmdline and "blueman-rfcomm-watcher" in cmdline:'
+  ''
+  + lib.optionalString withPulseAudio ''
     sed -i 's,CDLL(",CDLL("${libpulseaudio.out}/lib/,g' blueman/main/PulseAudioUtils.py
   '';
 
@@ -83,6 +91,7 @@ stdenv.mkDerivation rec {
         dnsmasq
         dhcpcd
         iproute2
+        procps
       ]
     }"
     "--suffix PATH ':' ${lib.makeBinPath [ xdg-utils ]}"
