From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixosTests.repath-studio: remove speech-dispatcher
Date: Tue, 08 Dec 2026 14:36:48 +0000
Message-ID: <599359.patch.69bb96a37823@nixpkgs.nixlore.dev>
In-Reply-To: <599359@nixpkgs.nixlore.dev>
References: <599359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599359/commits/69bb96a378239583bb921f49cd8951f5f2721a56
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 nixos/tests/repath-studio.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/tests/repath-studio.nix b/nixos/tests/repath-studio.nix
index e47e36cc2ef7..fb0bdc9ef4a5 100644
--- a/nixos/tests/repath-studio.nix
+++ b/nixos/tests/repath-studio.nix
@@ -20,6 +20,9 @@
         services.xserver.enable = true;
         test-support.displayManager.auto.user = "alice";
 
+        # reduce closure size for this test
+        services.speechd.enable = false;
+
         environment.systemPackages = with pkgs; [
           xdotool
           repath-studio
