From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] home-assistant: update component packages
Date: Mon, 16 Nov 2026 14:53:17 +0000
Message-ID: <589054.patch.816f93a8be4f@nixpkgs.nixlore.dev>
In-Reply-To: <589054@nixpkgs.nixlore.dev>
References: <589054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589054/commits/816f93a8be4f997cc73afa421851406172bebbec
X-GitHub-Login: isomarcte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index a5803a7f5e29..28699722fb29 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -2100,7 +2100,9 @@
         evohome-async
       ];
     "exicom_spin_ble" =
-      ps: with ps; [
+      ps:
+      with ps;
+      [
         aioesphomeapi
         aiohasupervisor
         aioruuvigateway
@@ -2126,8 +2128,10 @@
         pysmlight
         pyspeex-noise
         serialx
+        spinev-ble
         zeroconf
-      ]; # missing inputs: spinev-ble
+      ]
+      ++ spinev-ble.optional-dependencies.bleak;
     "ezviz" =
       ps: with ps; [
         ha-ffmpeg
@@ -9095,6 +9099,7 @@
     "everlights"
     "evil_genius_labs"
     "evohome"
+    "exicom_spin_ble"
     "ezviz"
     "faa_delays"
     "facebook"
