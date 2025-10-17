From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-initrd: only include glibc nss modules on gnu systems
Date: Fri, 17 Oct 2025 01:47:01 +0000
Message-ID: <452738.rc2437997248@nixpkgs.nixlore.dev>
In-Reply-To: <452738.rc2437990351@nixpkgs.nixlore.dev>
References: <452738@nixpkgs.nixlore.dev> <452738.rc2437990351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452738#discussion_r2437997248
X-GitHub-Login: MatthewCroughan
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

Oh, that's interesting, that's probably also a treewide fix for most conditions in nixpkgs who wrongly depend upon hostPlatform in the way that I am here :thinking:
