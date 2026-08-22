From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/i2pd: fix config check for yggdrasil-only setups
Date: Sat, 22 Aug 2026 19:21:22 +0000
Message-ID: <554625.rc3836818165@nixpkgs.nixlore.dev>
In-Reply-To: <554625.rc3836613585@nixpkgs.nixlore.dev>
References: <554625@nixpkgs.nixlore.dev> <554625.rc3836613585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554625#discussion_r3836818165
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
> @@ -457,10 +462,6 @@ in
>              conf="${i2pdCheckedConfig.conf}"
>              tunconf="${i2pdCheckedConfig.tunconf}"
>  
> -            # Disable connectivity, in case build sandbox is disabled

Fair catch, originally I had this as the check config override:
```nix
i2pdCheckedConfig = gen "placeholder" (
  lib.recursiveUpdate cfg.settings {
    ipv4 = false;
    ipv6 = false;
    meshnets.yggdrasil = false;
    ntcp2 = {
      enabled = true;
      published = false;
    };
    ssu2 = {
      enabled = false;
      published = false;
    };
  }
);
```

Which included the now removed ipv4 and ipv6 overrides. But to advance the review process I decided to follow https://github.com/NixOS/nixpkgs/pull/554625#issuecomment-5354313281 and slim it down to just ntcp. And forgot to keep ipv4 and ipv6.

I brought back the ipv4 and ipv6 overrides.
