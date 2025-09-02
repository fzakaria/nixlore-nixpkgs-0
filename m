From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules: support extraInstallCommands with generic-extlinux-compatible
Date: Tue, 02 Sep 2025 12:35:00 +0000
Message-ID: <433128.rc2315950472@nixpkgs.nixlore.dev>
In-Reply-To: <433128.patch.55cd5738b0a2@nixpkgs.nixlore.dev>
References: <433128@nixpkgs.nixlore.dev> <433128.patch.55cd5738b0a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433128#discussion_r2315950472
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix b/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix
> @@ -116,6 +125,9 @@ in
>          + flip concatMapStrings cfg.mirroredBoots (args: ''
>            ${builder} ${builderArgs} -d '${args.path}' -c "$@"
>          '')
> +        + ''
> +          ${cfg.extraInstallCommands}
> +        ''

```suggestion
        + cfg.extraInstallCommands
```
Would this also work?
