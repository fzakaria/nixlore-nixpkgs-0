From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: fix pcsc for darwin
Date: Sat, 16 May 2026 09:30:14 +0000
Message-ID: <520328.rc3252591228@nixpkgs.nixlore.dev>
In-Reply-To: <520328.rc3252535089@nixpkgs.nixlore.dev>
References: <520328@nixpkgs.nixlore.dev> <520328.rc3252535089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520328#discussion_r3252591228
X-GitHub-Login: ryand56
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

I minimized the patch down, does this fix the root issue? I don't think pcsclite can be modified here, it can break other packages
