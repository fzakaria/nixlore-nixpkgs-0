From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_latest_libre: mark as broken
Date: Tue, 30 Sep 2025 19:09:51 +0000
Message-ID: <447562.patch.c17094d07506@nixpkgs.nixlore.dev>
In-Reply-To: <447562@nixpkgs.nixlore.dev>
References: <447562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447562/commits/c17094d07506fef28a93d7e5986122203e6c0d00
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been broken for long enough
First broken build 2025-05-27 03:15:41  -> This build 2025-09-27
09:45:49
---
 pkgs/top-level/linux-kernels.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 1faba9a7f1b5..abdb7988cfc9 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -284,7 +284,7 @@ in
 
         linux_libre = deblobKernel packageAliases.linux_default.kernel;
 
-        linux_latest_libre = deblobKernel packageAliases.linux_latest.kernel;
+        linux_latest_libre = markBroken (deblobKernel packageAliases.linux_latest.kernel);
 
         linux_6_12_hardened = hardenedKernelFor kernels.linux_6_12 { };
 
