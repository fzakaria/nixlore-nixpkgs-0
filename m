From: "cotrone" <cotrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clevis: build and wrap clevis-luks-askpass and add boot.initrd.clevisLuksAskpass module
Date: Tue, 21 Apr 2026 06:23:04 +0000
Message-ID: <491919.rc3115446203@nixpkgs.nixlore.dev>
In-Reply-To: <491919.rc3114792979@nixpkgs.nixlore.dev>
References: <491919@nixpkgs.nixlore.dev> <491919.rc3114792979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491919#discussion_r3115446203
X-GitHub-Login: cotrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clevis/package.nix b/pkgs/by-name/cl/clevis/package.nix
> @@ -74,11 +77,26 @@ stdenv.mkDerivation (finalAttrs: {
>    # The xargs command is a little bit convoluted because a simpler version would
>    # be vulnerable to code injection. This hint is a courtesy of Stack Exchange:
>    # https://unix.stackexchange.com/a/267438
> +  #
> +  # Meson's find_program only searches paths relative to the build prefix

The [binaries] section wouldn't match against the current sd_reply_pass lookup (https://github.com/latchset/clevis/blob/v21/src/luks/systemd/meson.build#L3-L9) since all the candidates are absolute paths. I think it would still require a similar patch.
