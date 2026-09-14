From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/btrfs: add autoBalance option
Date: Mon, 14 Sep 2026 03:47:18 +0000
Message-ID: <540675.rc4002063439@nixpkgs.nixlore.dev>
In-Reply-To: <540675.patch.f7a0dd40cb56@nixpkgs.nixlore.dev>
References: <540675@nixpkgs.nixlore.dev> <540675.patch.f7a0dd40cb56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540675#discussion_r4002063439
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/btrfs.nix b/nixos/modules/tasks/filesystems/btrfs.nix
> @@ -26,16 +26,65 @@ let
> [...]
> +          {manpage}`systemd.time(7)`
> +          for more information on the syntax.
> +        '';
> +      };
> +
> +      dusage = mkOption {
> +        default = 20;
> +        type = types.ints.between 0 100;

I think this is too strict, since [ranges](https://man7.org/linux/man-pages/man8/btrfs-balance.8.html#FILTERS) are allowed too.

Maybe add the following to the let bindings and use it for `dusage` and `musage`

```nix
usageType =
  let
    inherit (types) either ints strMatching;
    percentRegex = "([0-9]?[0-9]|100)";
    rangeRegex = "(${percentRegex}?\\.\\.)?${percentRegex}";
  in
  either (ints.between 0 100) (strMatching rangeRegex);
```
