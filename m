From: "Robbert Gurdeep Singh" <Robbert.GurdeepSingh@imec.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nextcloud35Packages.apps.recognize: also replace ffmpeg_binary with nix controlled path
Date: Tue, 17 Nov 2026 16:36:20 +0000
Message-ID: <589576.patch.4b0b6225debc@nixpkgs.nixlore.dev>
In-Reply-To: <589576@nixpkgs.nixlore.dev>
References: <589576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589576/commits/4b0b6225debca5a6b285cb9d99aaf3fd55edcf8e
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nextcloud/packages/apps/recognize.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/packages/apps/recognize.nix b/pkgs/servers/nextcloud/packages/apps/recognize.nix
index 24f196bb7278..7d3e7b0094dd 100644
--- a/pkgs/servers/nextcloud/packages/apps/recognize.nix
+++ b/pkgs/servers/nextcloud/packages/apps/recognize.nix
@@ -78,16 +78,22 @@ stdenv.mkDerivation rec {
   postPatch = ''
     # Make it clear we are not reading the node in settings
     sed -i "/'node_binary'/s:'""':'Nix Controlled':" recognize/lib/Service/SettingsService.php
+    sed -i "/'ffmpeg_binary'/s:'""':'Nix Controlled':" recognize/lib/Service/SettingsService.php
 
-    # Replace all occurrences of node (and check that we actually removed them all)
+    # Replace all occurrences of node and ffmpeg (and check that we actually removed them all)
     test "$(grep "get[a-zA-Z]*('node_binary'" recognize/lib/**/*.php | wc -l)" -gt 0
+    test "$(grep "get[a-zA-Z]*('ffmpeg_binary'" recognize/lib/**/*.php | wc -l)" -gt 0
     substituteInPlace recognize/lib/**/*.php \
       --replace-quiet "\$this->settingsService->getSetting('node_binary')" "'${lib.getExe nodejs}'" \
       --replace-quiet "\$this->config->getAppValueString('node_binary', '""')" "'${lib.getExe nodejs}'" \
       --replace-quiet "\$this->config->getAppValueString('node_binary')" "'${lib.getExe nodejs}'" \
       --replace-quiet "\$this->config->getAppValueString('node_binary', ''', lazy: true)" "'${lib.getExe nodejs}'" \
-      --replace-quiet "\$this->config->getAppValueString('node_binary', lazy: true)" "'${lib.getExe nodejs}'"
+      --replace-quiet "\$this->config->getAppValueString('node_binary', lazy: true)" "'${lib.getExe nodejs}'" \
+      --replace-quiet "\$this->settingsService->getSetting('ffmpeg_binary')" "'${lib.getExe ffmpeg-headless}'" \
+      --replace-quiet "\$this->config->getAppValueString('ffmpeg_binary', ''', lazy: true)" "'${lib.getExe ffmpeg-headless}'" \
+      --replace-quiet "\$this->config->getAppValueString('ffmpeg_binary', lazy: true)" "'${lib.getExe ffmpeg-headless}'"
     test "$(grep "get[a-zA-Z]*('node_binary'" recognize/lib/**/*.php | wc -l)" -eq 0
+    test "$(grep "get[a-zA-Z]*('ffmpeg_binary'" recognize/lib/**/*.php | wc -l)" -eq 0
 
     # Skip trying to install it... (less warnings in the log)
     sed  -i '/public function run/areturn ; //skip' recognize/lib/Migration/InstallDeps.php
