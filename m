From: "badele" <badele@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/facter: add debug reporting for generated config
Date: Fri, 12 Jun 2026 14:22:15 +0000
Message-ID: <530006.rc3404023240@nixpkgs.nixlore.dev>
In-Reply-To: <530006.rc3403191535@nixpkgs.nixlore.dev>
References: <530006@nixpkgs.nixlore.dev> <530006.rc3403191535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530006#discussion_r3404023240
X-GitHub-Login: badele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/facter/system.nix b/nixos/modules/hardware/facter/system.nix
> @@ -5,14 +5,15 @@
> [...]
> -        config.hardware.facter.report.system or null != null
> -        && !(options.nixpkgs.hostPlatform.readOnly or false)
> -      )
> -      {
> -        hostPlatform = lib.mkDefault config.hardware.facter.report.system;
> -      };
> +    let
> +      hasExplicitReport =

As I mentioned in the `clan.lol` Matrix channel, I went through at least 8 iterations trying to fix a CI issue, especially around the `hostPlatform` assignment.

I relied on Codex to help solve that problem, since the suggested approach seemed coherent to me.

The CI error I was trying to fix was this one:

```text
error: The option `nodes.machine.nixpkgs.hostPlatform' is read-only, but it's set multiple times.
```
