From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/firefoxpwa: ensure Jellyfin readiness and increase disk size
Date: Fri, 17 Apr 2026 17:58:15 +0000
Message-ID: <510973.patch.cec1a8e6bd86@nixpkgs.nixlore.dev>
In-Reply-To: <510973@nixpkgs.nixlore.dev>
References: <510973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510973/commits/cec1a8e6bd864cc0084d425dacf19c260d0e8168
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add required VM disk space for Jellyfin (2 GiB) and wait for web manifest endpoint before installing PWA
---
 nixos/tests/firefoxpwa.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/firefoxpwa.nix b/nixos/tests/firefoxpwa.nix
index 0e664dfc6e49..b8cf0578da08 100644
--- a/nixos/tests/firefoxpwa.nix
+++ b/nixos/tests/firefoxpwa.nix
@@ -19,6 +19,8 @@
       };
 
       services.jellyfin.enable = true;
+      # Jellyfin requires at least 2 GB of disk space
+      virtualisation.diskSize = 3 * 1024; # 3 GB
     };
 
   enableOCR = true;
@@ -26,9 +28,12 @@
   testScript = ''
     machine.start()
 
-    with subtest("Install a progressive web app"):
+    with subtest("Wait for Jellyfin to be ready"):
         machine.wait_for_unit("jellyfin.service")
         machine.wait_for_open_port(8096)
+        machine.wait_until_succeeds("curl -fs http://localhost:8096/web/manifest.json")
+
+    with subtest("Install a progressive web app"):
         machine.succeed("firefoxpwa site install http://localhost:8096/web/manifest.json >&2")
 
     with subtest("Launch the progressive web app"):
