From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: avoid crashing when fds are closed during switch by using `systemd-run --wait --verbose` instead of `systemd-run --pipe`
Date: Thu, 01 Oct 2026 08:51:34 +0000
Message-ID: <506897.c5928033369@nixpkgs.nixlore.dev>
In-Reply-To: <506897@nixpkgs.nixlore.dev>
References: <506897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506897#issuecomment-5928033369
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `--output=cat` was added in `systemd-261`. My wife's laptop was running quite an outdated unstable (around 1.5 releases) from Nov 2025. It had `systemd-258` and that causes system rebuilds to fail consistently as:
> 
> ```
> $ sudo nixos-rebuild switch
> [...]
> systemd-run: unrecognized option '--output=cat'
> Command 'systemd-run -E LOCALE_ARCHIVE -E NIXOS_INSTALL_BOOTLOADER -E NIXOS_NO_CHECK --collect --no-ask-password --wait --verbose --output=cat --quiet --service-type=exec --unit=nixos-rebuild-switch-to-configuration /nix/store/542aqp4rhh3mw4aly3fcqs7987k5ywad-nixos-system-skvadr-26.11pre1082427.b4fd65b198c5/bin/switch-to-configuration switch' returned non-zero exit status 1.
> ```
> 
> ```
> $ systemd-run --version
> systemd 258 (258.2)
> ```
> 
> ```
> $ nixos-version
> 25.11pre901419.5ae3b07d8d65 (Xantusia)
> ```
> 
> I understand it's quite big version jump, but maybe `systemd` was updated not so long ago and it would be a problem for more people? Any chance to have it more resilient against the older versions of `systemd`?

That is a good catch, thanks. I think I will add a check for systemd-run version before using the new flag.
