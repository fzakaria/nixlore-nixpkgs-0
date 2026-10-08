From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prismlauncher: add riscv64 support
Date: Thu, 08 Oct 2026 06:08:37 +0000
Message-ID: <571619.patch.38a34e4e6b42@nixpkgs.nixlore.dev>
In-Reply-To: <571619@nixpkgs.nixlore.dev>
References: <571619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571619/commits/38a34e4e6b42f092029629b2f6f2ad34a288eb5c
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prismlauncher/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/prismlauncher/package.nix b/pkgs/by-name/pr/prismlauncher/package.nix
index 3a4f6442374e..deed92f8d242 100644
--- a/pkgs/by-name/pr/prismlauncher/package.nix
+++ b/pkgs/by-name/pr/prismlauncher/package.nix
@@ -37,7 +37,7 @@
   additionalPrograms ? [ ],
   controllerSupport ? stdenv.hostPlatform.isLinux,
   gamemodeSupport ? stdenv.hostPlatform.isLinux,
-  jdks ? [
+  jdks ? lib.filter (lib.meta.availableOn stdenv.hostPlatform) [
     jdk25
     jdk21
     jdk17
