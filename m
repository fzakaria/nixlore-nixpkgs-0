From: "railwhale" <railwhale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `readOnlyPkgs` Fails Due to lib.mkIf Definition in `hardware/facter/system.nix`
Date: Mon, 27 Oct 2025 03:16:34 +0000
Message-ID: <454884.c3449341350@nixpkgs.nixlore.dev>
In-Reply-To: <454884@nixpkgs.nixlore.dev>
References: <454884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454884#issuecomment-3449341350
X-GitHub-Login: railwhale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed it by removing the `mkIf` and using the existing `optionalAttrs` for all checks.

```nix
nixpkgs =
  lib.optionalAttrs
    (
      !(options ? virtualisation.test)
      && config.hardware.facter.report.system or null != null
      && !options.nixpkgs.pkgs.isDefined
    )
    {
      hostPlatform = lib.mkDefault config.hardware.facter.report.system;
    };
```
