From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: add stable current-system entry
Date: Sat, 24 Oct 2026 13:20:38 +0000
Message-ID: <569250.rc4367247385@nixpkgs.nixlore.dev>
In-Reply-To: <569250.rc4207645807@nixpkgs.nixlore.dev>
References: <569250@nixpkgs.nixlore.dev> <569250.rc4207645807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569250#discussion_r4367247385
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
> @@ -362,6 +369,17 @@ def config_entry(levels: int, bootspec: BootSpec, label: str, time: str) -> str:
>              entry += "module_path: " + get_kernel_uri(initrd_secrets_path) + "\n"
>  
>          os.umask(old_umask)
> +    entry_payloads[bootspec.toplevel] = entry
> +    return entry
> +
> +
> +def config_entry(levels: int, bootspec: BootSpec, label: str, time: str | None) -> str:

Which generation is the current stable entry, how would we know? Does it show the generation number there as well?
