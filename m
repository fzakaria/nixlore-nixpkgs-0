From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] home-assistant: fix update-component-packages.py
Date: Sun, 16 Nov 2025 08:02:51 +0000
Message-ID: <462161.patch.61abc6ddbd7b@nixpkgs.nixlore.dev>
In-Reply-To: <462161@nixpkgs.nixlore.dev>
References: <462161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462161/commits/61abc6ddbd7b2e3c5fbdb93df63a380a457c0232
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't want to use the versioned attribute python3Packages.av_13 even
though we override av to be that package.
---
 pkgs/servers/home-assistant/update-component-packages.py | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/update-component-packages.py b/pkgs/servers/home-assistant/update-component-packages.py
index ab29b720baad..3667f70331bd 100755
--- a/pkgs/servers/home-assistant/update-component-packages.py
+++ b/pkgs/servers/home-assistant/update-component-packages.py
@@ -39,6 +39,7 @@ PKG_SET = "home-assistant.python.pkgs"
 # If some requirements are matched by multiple or no Python packages, the
 # following can be used to choose the correct one
 PKG_PREFERENCES = {
+    "av": "av",
     "fiblary3": "fiblary3-fork",  # https://github.com/home-assistant/core/issues/66466
     "HAP-python": "hap-python",
     "ha-av": "av",
