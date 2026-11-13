From: "Ulises Britos" <ubritos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] t3code: use nixpkgs cloudflared for T3 Connect
Date: Fri, 13 Nov 2026 18:35:49 +0000
Message-ID: <587795.patch.c834f30011b7@nixpkgs.nixlore.dev>
In-Reply-To: <587795@nixpkgs.nixlore.dev>
References: <587795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587795/commits/c834f30011b79d20ab2e6e437493824644bfed9e
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set T3CODE_CLOUDFLARED_PATH to the packaged cloudflared binary in
both T3 Code wrappers, keeping user overrides through --set-default.

Assisted-by: ChatGPT (OpenAI GPT-6)
---
 pkgs/by-name/t3/t3code/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
index a380fbeee98a..6e06b4909ca5 100644
--- a/pkgs/by-name/t3/t3code/package.nix
+++ b/pkgs/by-name/t3/t3code/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   callPackage,
+  cloudflared,
   symlinkJoin,
   makeBinaryWrapper,
   enableAzureDevOps ? false,
@@ -58,6 +59,12 @@ let
       ":"
       (lib.makeBinPath runtimePackages)
     ]
+    # Use nixpkgs cloudflared for T3 Connect instead of downloading a copy at runtime.
+    ++ [
+      "--set-default"
+      "T3CODE_CLOUDFLARED_PATH"
+      (lib.getExe cloudflared)
+    ]
     ++ lib.optionals enableResourceMonitor [
       "--set-default"
       "T3CODE_RESOURCE_MONITOR_PATH"
