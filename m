From: "gruvery-systems" <gruvery-systems@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: add stable current-system entry
Date: Wed, 04 Nov 2026 15:36:11 +0000
Message-ID: <569250.rc4469627780@nixpkgs.nixlore.dev>
In-Reply-To: <569250.rc4207645807@nixpkgs.nixlore.dev>
References: <569250@nixpkgs.nixlore.dev> <569250.rc4207645807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569250#discussion_r4469627780
X-GitHub-Login: gruvery-systems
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

@JohnRTitor 
Sorry for the slow reply. Currently, the stable entry shows the bootspec label but not the generation number. I agree that it should identify which generation it will boot.

I’ll add the generation information to its description while keeping the title `NixOS` stable. The description will correspond to the entry’s actual boot target, not simply the newest generation. Selecting an older generation from the historical menu won’t change the stable entry; reinstalling the boot configuration during a rollback will update it accordingly.
