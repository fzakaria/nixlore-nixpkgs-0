From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: use (u)mount binaries from /run/wrappers/bin/
Date: Sun, 24 May 2026 18:54:32 +0000
Message-ID: <523349.rc3295147827@nixpkgs.nixlore.dev>
In-Reply-To: <523349.rc3295105932@nixpkgs.nixlore.dev>
References: <523349@nixpkgs.nixlore.dev> <523349.rc3295105932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523349#discussion_r3295147827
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

Honestly I'm not sure. I'd like to get the rest of the @NixOS/systemd team's thoughts on what we should do about systemd needing an suid mount for user mount units. AFAICT that requirement is essentially non-negotiable for correct behavior, but I'm really not sure how best to fulfill it.
