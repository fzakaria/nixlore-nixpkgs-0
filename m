From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ctx: fix eval on unsupported systems
Date: Thu, 20 Aug 2026 23:39:00 +0000
Message-ID: <554866.patch.5a9802846aa3@nixpkgs.nixlore.dev>
In-Reply-To: <554866@nixpkgs.nixlore.dev>
References: <554866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554866/commits/5a9802846aa39536db0b6ec73f8545a439785525
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ct/ctx/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ct/ctx/package.nix b/pkgs/by-name/ct/ctx/package.nix
index 3309c7e95d41..37e3ac1582db 100644
--- a/pkgs/by-name/ct/ctx/package.nix
+++ b/pkgs/by-name/ct/ctx/package.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
-  env.ARCH = stdenv.hostPlatform.parsed.cpu.arch;
+  env.ARCH = stdenv.hostPlatform.parsed.cpu.arch or stdenv.hostPlatform.parsed.cpu.name;
 
   configureScript = "./configure.sh";
   configureFlags = lib.optional enableFb "--enable-fb";
