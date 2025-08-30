From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] lib.systems: Add zigTarget
Date: Sat, 30 Aug 2025 13:27:03 +0000
Message-ID: <438621.patch.e7817d7ccf5c@nixpkgs.nixlore.dev>
In-Reply-To: <438621@nixpkgs.nixlore.dev>
References: <438621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438621/commits/e7817d7ccf5cbc8e495eb598f263764db6528140
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Zig has its own idea of what a target triple is. Implement these in
lib.systems.
---
 lib/systems/default.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index 77247d269808..a66c0fc0e058 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -370,6 +370,22 @@ let
         # Handle Android SDK and NDK versions.
         androidSdkVersion = args.androidSdkVersion or null;
         androidNdkVersion = args.androidNdkVersion or null;
+
+        zigTarget =
+          let
+            cpu = final.parsed.cpu.name;
+            os =
+              if final.isMacOS then
+                "macos" # Instead of "darwin"
+              else
+                final.parsed.kernel.name;
+            abi =
+              {
+                "unknown" = "none"; # e.g. x86_64-macos-none
+              }
+              .${final.parsed.abi.name} or final.parsed.abi.name;
+          in
+          args.zigTarget or "${cpu}-${os}-${abi}";
       }
       // (
         let
