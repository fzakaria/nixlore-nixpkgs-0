From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aggregateModules: auto-extract modules output from kernel derivations
Date: Mon, 01 Sep 2025 13:03:14 +0000
Message-ID: <439178.patch.d21714d7652f@nixpkgs.nixlore.dev>
In-Reply-To: <439178@nixpkgs.nixlore.dev>
References: <439178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439178/commits/d21714d7652f85dafba0cecf0623391a5fe1039c
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since https://github.com/NixOS/nixpkgs/pull/423933
nixpkgs kernel have a seperate "modules" output for kernel.
This check now acts similar to lib.getBin/lib.getLib etc.
---
 pkgs/os-specific/linux/kmod/aggregator.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kmod/aggregator.nix b/pkgs/os-specific/linux/kmod/aggregator.nix
index 153eda3a7eef..7358dadb4fde 100644
--- a/pkgs/os-specific/linux/kmod/aggregator.nix
+++ b/pkgs/os-specific/linux/kmod/aggregator.nix
@@ -9,7 +9,8 @@
 buildEnv {
   inherit name;
 
-  paths = modules;
+  # Automatically extract the "modules" output from derivations that have it
+  paths = map (m: m.modules or m) modules;
 
   postBuild = ''
     source ${stdenvNoCC}/setup
