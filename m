From: "SarcevicAntonio" <SarcevicAntonio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild boot --flake fails in systemd.unit=rescue.target, but manual switch-to-configuration boot works
Date: Wed, 03 Jun 2026 16:17:55 +0000
Message-ID: <495490.c4614484284@nixpkgs.nixlore.dev>
In-Reply-To: <495490@nixpkgs.nixlore.dev>
References: <495490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495490#issuecomment-4614484284
X-GitHub-Login: SarcevicAntonio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i also ran into this issue. i tried re-building my nixos from rescue mode after i removed an old partition that i no longer used without first removing it form my hardware config and rebuilding beforehand. it threw me into rescue mode since it couldn't mount the non-existing partition anymore.

i thought i could simply fix my `hardware-configuration.nix` and run `nixos-rebuild switch`, however i got this error when i ran the rebuild:

```
Failed to connect to system scope bus via local transport: Connection refused
Command 'systemd-run -E LOCALE_ARCHIVE -E NIXOS_INSTALL_BOOTLOADER -E NIXOS_NO_CHECK --collect --no-ask-password --pipe --quiet --service-type=exec --unit=nixos-rebuild-switch-to-configuration /nix/store/{hash}-nixos-system-nixos.26.05.889.b51232d7d436/bin/switch-to-configuration boot' returned non-zero exit status 1.
```

the workaround from above worked:
1. run `nixos-rebuild build`
2. run `./result/bin/switch-to-configuration boot`

---

however i was really confused, and don't understand why this workaround is required. why does the `switch-to-configuration` script from `result` work, but the one from `nix/store` not?
