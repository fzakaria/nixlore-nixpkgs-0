From: "Random-Scientist" <Random-Scientist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: fix pcsc for darwin
Date: Sat, 16 May 2026 08:41:02 +0000
Message-ID: <520328.rc3252535089@nixpkgs.nixlore.dev>
In-Reply-To: <520328@nixpkgs.nixlore.dev>
References: <520328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520328#discussion_r3252535089
X-GitHub-Login: Random-Scientist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keepassxc/darwin-fix-pcsc.patch b/pkgs/by-name/ke/keepassxc/darwin-fix-pcsc.patch
> @@ -0,0 +1,22 @@
> [...]
> +index 88e4ea62..e26dc43f 100644
> +--- a/src/keys/drivers/YubiKeyInterfacePCSC.cpp
> ++++ b/src/keys/drivers/YubiKeyInterfacePCSC.cpp
> +@@ -31,15 +31,8 @@
> + #define MAX_READERNAME 128
> + #endif
> + 
> +-// PCSC framework on OSX uses unsigned int

~~I don't think this fixes the root issue because pcsclite 2.4.1 defines LONG to be uint32_t on `__APPLE__`, which should match the type used in the xcode packaged source, see https://salsa.debian.org/rousseau/PCSC/-/blob/2.4.1/src/PCSC/wintypes.h?ref_type=tags~~
edit: this is not true
