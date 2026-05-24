From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: use (u)mount binaries from /run/wrappers/bin/
Date: Sun, 24 May 2026 18:19:08 +0000
Message-ID: <523349.rc3295105932@nixpkgs.nixlore.dev>
In-Reply-To: <523349.patch.e08abe78d91f@nixpkgs.nixlore.dev>
References: <523349@nixpkgs.nixlore.dev> <523349.patch.e08abe78d91f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523349#discussion_r3295105932
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -433,8 +434,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    (let
> +      umount-wrapped = writeScript "umount-wrapped" ''
> +        #!/bin/sh
> +        [ -k /run/wrappers/bin/umount ] && exec /run/wrappers/bin/umount "$@"
> +        [ -k /usr/bin/umount ] && exec /usr/bin/umount "$@"
> +        exec "${lib.getOutput "mount" util-linux}/bin/umount" "$@"
> +    '';
> +    in lib.mesonOption "umount-path" "${umount-wrapped}")

Absolutely not. If systemd is confused about what executable to use, we cannot be resolving that with a cheap shim that makes up some of its own rules about how to clear that confusion. If systemd wants a specific executable path, then we should give it a specific executable path, not an executable that goes on to pick the real executable. I would much rather just set up the suid wrappers in stage 1.

That said, I do think it's worth questioning how systemd gets binaries like this in the first place. We've been increasingly moving toward "late-binding" stuff like this, where it doesn't really make sense to consider something a build input of a package since it's more of a host environment factor. Should `mount` / `umount` be such a thing? i.e. Should systemd be getting them from `PATH`? I'm not sure.
