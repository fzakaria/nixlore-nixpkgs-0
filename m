From: "bokicoder" <bokicoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: fix secure boot key generation when using impermanence
Date: Tue, 19 May 2026 10:22:40 +0000
Message-ID: <514762.rc3265531449@nixpkgs.nixlore.dev>
In-Reply-To: <514762.rc3264551955@nixpkgs.nixlore.dev>
References: <514762@nixpkgs.nixlore.dev> <514762.rc3264551955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514762#discussion_r3265531449
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
> @@ -557,7 +557,7 @@ def install_bootloader() -> None:
>  
>          if config('secureBoot', 'enable'):
>              sbctl = os.path.join(str(config('secureBoot', 'sbctl')), 'bin', 'sbctl')
> -            if not os.path.exists("/var/lib/sbctl") and config('secureBoot', 'autoGenerateKeys'):
> +            if not os.path.exists("/var/lib/sbctl/keys") and config('secureBoot', 'autoGenerateKeys'):

What if `/var/lib/sbctl/keys` is made persistent? The chance is pretty low.
