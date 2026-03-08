From: "zeus" <zeus1999@vip.qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant: pin psutil to 7.1.2 for systemmonitor
Date: Sun, 08 Mar 2026 12:54:22 +0000
Message-ID: <497895.patch.1a13c9cc3d02@nixpkgs.nixlore.dev>
In-Reply-To: <497895@nixpkgs.nixlore.dev>
References: <497895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497895/commits/1a13c9cc3d02580116ec2d0b1849092f78b22032
X-GitHub-Login: zeus-x99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 0248e3c6612d..a9b1dbb701e9 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -223,6 +223,20 @@ let
         doCheck = false;
       });
 
+      # Pinned because systemmonitor in Home Assistant 2026.2.3 still requires
+      # psutil 7.1.2 and breaks with psutil 7.2.1 (missing sbattery in
+      # psutil._common).
+      psutil = super.psutil.overridePythonAttrs (oldAttrs: rec {
+        version = "7.1.2";
+        src = fetchFromGitHub {
+          owner = "giampaolo";
+          repo = "psutil";
+          tag = "release-${version}";
+          hash = "sha256-LyGnLrq+SzCQmz8/P5DOugoNEyuH0IC7uIp8UAPwH0U=";
+        };
+        doCheck = false;
+      });
+
       wolf-comm = super.wolf-comm.overridePythonAttrs rec {
         version = "0.0.23";
         src = fetchFromGitHub {
