From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] linux: fix backwards-compat of structuredExtraConfig vs extraStructuredConfig
Date: Thu, 28 Aug 2025 05:04:22 +0000
Message-ID: <437784.patch.267f471e940e@nixpkgs.nixlore.dev>
In-Reply-To: <437784@nixpkgs.nixlore.dev>
References: <437784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437784/commits/267f471e940e60fef1fd760e277df8a5d33020bc
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow-up on #431115: the change from extraStructuredConfig
to structuredExtraConfig is breaking. This patch accepts both variants
(but not at the same time) and gives an eval-time warning about the
hard-rename in unstable/25.11.
---
 pkgs/os-specific/linux/kernel/generic.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index 050ce72b5f4b..97c6e88e7b3f 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -137,10 +137,23 @@ let
       structuredConfigFromPatches = map (
         {
           structuredExtraConfig ? { },
+          extraStructuredConfig ? { },
           ...
         }:
         {
-          settings = structuredExtraConfig;
+          settings =
+            if extraStructuredConfig != { } then
+              assert lib.assertMsg (structuredExtraConfig == { }) ''
+                Using both `extraStructuredConfig` & `structuredExtraConfig` for a single kernel
+                patch is not supported!
+              '';
+              lib.warn ''
+                Passing `extraStructuredConfig` to the Linux kernel build
+                (e.g. via `boot.kernelPatches` in NixOS) is deprecated and will fail at
+                evaluation in 25.11. Use `structuredExtraConfig` instead.
+              '' extraStructuredConfig
+            else
+              structuredExtraConfig;
         }
       ) kernelPatches;
 
