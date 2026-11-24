From: "Yiheng He" <yiheng.he@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] t3code: opt out of telemetry by default
Date: Tue, 24 Nov 2026 17:37:46 +0000
Message-ID: <592653.patch.012c675ecf52@nixpkgs.nixlore.dev>
In-Reply-To: <592653@nixpkgs.nixlore.dev>
References: <592653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592653/commits/012c675ecf52acf762db0984b06a00cb1dc77777
X-GitHub-Login: hey2022
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/t3/t3code/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
index 6e06b4909ca5..2391b3c2f315 100644
--- a/pkgs/by-name/t3/t3code/package.nix
+++ b/pkgs/by-name/t3/t3code/package.nix
@@ -28,6 +28,7 @@
   enableOpencode ? false,
   opencode,
   enableResourceMonitor ? true,
+  enableTelemetry ? false,
   t3code-unwrapped ? callPackage ./unwrapped.nix { },
   t3code-resource-monitor ? callPackage ./resource-monitor.nix { inherit t3code-unwrapped; },
 }:
@@ -65,6 +66,13 @@ let
       "T3CODE_CLOUDFLARED_PATH"
       (lib.getExe cloudflared)
     ]
+    # Upstream has no setting to turn telemetry off, so opt out by default.
+    # https://github.com/pingdotgg/t3code/issues/1397
+    ++ [
+      "--set-default"
+      "T3CODE_TELEMETRY_ENABLED"
+      (lib.boolToString enableTelemetry)
+    ]
     ++ lib.optionals enableResourceMonitor [
       "--set-default"
       "T3CODE_RESOURCE_MONITOR_PATH"
