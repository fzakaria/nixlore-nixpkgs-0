From: "Wanja Zaeske" <wanja.zaeske@dlr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux/buildLinux: remove forced `CONFIG_MODULES=y`
Date: Thu, 19 Feb 2026 16:11:38 +0000
Message-ID: <492153.patch.6193c61fff94@nixpkgs.nixlore.dev>
In-Reply-To: <492153@nixpkgs.nixlore.dev>
References: <492153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492153/commits/6193c61fff94358f730efee32e5805ff6708b76f
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems weird to prescribe the module system per default for
every kernel. Generally, `generic.nix` provides powerful and useful
abstraction over Linux kernel configuration, but especially in embedded
environments it is not always desirable to have the module system
enabled. Currently, I have it enabled only then to ship an empty
modules dir.

Whoever needs this, can still enable it via the `structuredExtraConfig`
argument. (Or gets it implicitly because defconfig usually enables it).
The `linux/kernel/build.nix` already autodetects whether modules are
enabled (tracked in the `isModular` let binding).

Signed-off-by: Wanja Zaeske <wanja.zaeske@dlr.de>
---
 pkgs/os-specific/linux/kernel/generic.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index 456e9052d5c2..be346798caea 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -296,7 +296,6 @@ let
         pos = builtins.unsafeGetAttrPos "version" args;
 
         config = {
-          CONFIG_MODULES = "y";
           CONFIG_FW_LOADER = "y";
           CONFIG_RUST = if withRust then "y" else "n";
         };
