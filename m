From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-initrd: only include glibc nss modules on gnu systems
Date: Fri, 17 Oct 2025 03:13:55 +0000
Message-ID: <452738.rc2438153895@nixpkgs.nixlore.dev>
In-Reply-To: <452738.rc2437990351@nixpkgs.nixlore.dev>
References: <452738@nixpkgs.nixlore.dev> <452738.rc2437990351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452738#discussion_r2438153895
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -586,7 +583,8 @@ in
>          "${pkgs.bashNonInteractive}/bin"
>        ]
>        ++ jobScripts
> -      ++ map (c: builtins.removeAttrs c [ "text" ]) (builtins.attrValues cfg.contents);
> +      ++ map (c: builtins.removeAttrs c [ "text" ]) (builtins.attrValues cfg.contents)
> +      ++ lib.optional (!pkgs.hostPlatform.isMusl) "${pkgs.glibc}/lib/libnss_files.so.2";

@MatthewCroughan I doubt that. This is a very particular situation where quite literally the only thing that matters is whether "glibc" is the libc.
