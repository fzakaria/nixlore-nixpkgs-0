From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/18] linux: drop redundant Make parallelism from `preInstall`
Date: Wed, 07 Oct 2026 01:38:28 +0000
Message-ID: <571141.patch.1fe6e500193c@nixpkgs.nixlore.dev>
In-Reply-To: <571141@nixpkgs.nixlore.dev>
References: <571141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571141/commits/1fe6e500193cbf68fca6620c1ffa93f9ce2cdf62
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `enableParallelInstalling` logic already handles this by default.
---
 pkgs/os-specific/linux/kernel/build.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/build.nix b/pkgs/os-specific/linux/kernel/build.nix
index 400bafc0adb5..99e90f5084b0 100644
--- a/pkgs/os-specific/linux/kernel/build.nix
+++ b/pkgs/os-specific/linux/kernel/build.nix
@@ -480,7 +480,6 @@ lib.makeOverridable (
         '';
       in
       ''
-        installFlags+=("-j$NIX_BUILD_CORES")
         export HOME=${installkernel}
       '';
 
