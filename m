From: "aaravrav" <37036762+aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] linuxPackages.hailo8: fix update script
Date: Tue, 24 Nov 2026 17:33:50 +0000
Message-ID: <592652.patch.67e0f28122b4@nixpkgs.nixlore.dev>
In-Reply-To: <592652@nixpkgs.nixlore.dev>
References: <592652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592652/commits/67e0f28122b4b0aa86323861b4819ed9995a667e
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/hailo8/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/hailo8/default.nix b/pkgs/os-specific/linux/hailo8/default.nix
index 3272326e1ec7..2e36b1ea4682 100644
--- a/pkgs/os-specific/linux/hailo8/default.nix
+++ b/pkgs/os-specific/linux/hailo8/default.nix
@@ -34,8 +34,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     updateScript = nix-update-script {
-      # 4.x versions track hailo8, later versions track newer hardware
-      extraArgs = [ "--version-regex '^4\\..*$'" ];
+      extraArgs = [
+        # 4.x versions track hailo8, later versions track newer hardware.
+        "--version-regex"
+        "v(4\\.[0-9]+\\.[0-9]+)$"
+        "--subpackage"
+        "tests.hailo8-firmware"
+      ];
     };
     tests = {
       inherit hailo8-firmware;
