From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] playit: init at 2.1.0, nixos/playit: init module
Date: Wed, 18 Nov 2026 15:40:03 +0000
Message-ID: <587981.rc4616635617@nixpkgs.nixlore.dev>
In-Reply-To: <587981.rc4616416826@nixpkgs.nixlore.dev>
References: <587981@nixpkgs.nixlore.dev> <587981.rc4616416826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587981#discussion_r4616635617
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/playit.nix b/nixos/modules/services/networking/playit.nix
> @@ -0,0 +1,121 @@
> [...]
> +      default = false;
> +      description = ''
> +        Whether to enable the playit agent, which tunnels local game servers to the internet.
> +
> +        Tunnels and their public addresses are configured on the
> +        [playit.gg website](https://playit.gg/account/tunnels), not in this module.
> +      '';
> +    };

I wanted to mention somewhere about the tunnel setup, `enable` option seemed like the best place.
If I do 
```nix
    enable = lib.mkEnableOption ''
      the playit agent, which tunnels local game servers to the internet.

      Tunnels and their public addresses are configured on the
      [playit.gg website](https://playit.gg/account/tunnels), not in this module.
    '';
```

IMO both the definition and resulting documentation looks awkward. 
Generated md looks like this:
```
## services\.playit\.enable

Whether to enable the playit agent, which tunnels local game servers to the internet\.

Tunnels and their public addresses are configured on the
[playit\.gg website](https://playit\.gg/account/tunnels), not in this module\.
\.

*Type:*
boolean
...
```


Notice the stray `.` on a newline. Because `mkEnableOption` adds it: https://github.com/NixOS/nixpkgs/blob/18a355c99d42bc02bffc960b2b173215095b47b4/lib/options.nix#L192


If you think it's more idiomatic, I don't mind changing it.
