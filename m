From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/polkit: modernize, make pkexec wrapper opt-in
Date: Wed, 10 Jun 2026 20:55:28 +0000
Message-ID: <530106.rc3391453062@nixpkgs.nixlore.dev>
In-Reply-To: <530106.patch.517a082accdd@nixpkgs.nixlore.dev>
References: <530106@nixpkgs.nixlore.dev> <530106.patch.517a082accdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530106#discussion_r3391453062
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/polkit.nix b/nixos/modules/security/polkit.nix
> @@ -58,25 +83,35 @@ in
> [...]
> -    ];
> -    systemd.services.polkit.stopIfChanged = false;
> +    systemd.services.polkit = {
> +      restartTriggers = [ config.system.path ];
> +      reloadTriggers = [
> +        config.environment.etc."polkit-1/rules.d/10-nixos.rules".source
> +      ];
> +      stopIfChanged = false;

```suggestion
```
https://github.com/NixOS/nixpkgs/blob/93522c9b6bf6b827bf1a083b776a3b38dbc10302/nixos/lib/systemd-unit-options.nix#L573-L586
I understand this is discouraged as it can accidentally execute the new `ExecStop`. The only reason i can see for this existing is nixos activation calling `pkexec`/`run0` and thus requiring polkit to restart "atomically". But as far as i can tell the nixos switch script gets elevation at the start, not during a half-baked switch. May need input from `nixos-rebuild-ng` folks though (or whatever does the switch, not my area of expertise)

I do somehow doubt that causes issues though: using uncached auth with `run0`, it asks for password at the very start, and when installing the bootloader, NOT during service restarts.
