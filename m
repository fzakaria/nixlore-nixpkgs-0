From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/sqm: Add smart queue management scripts
Date: Sun, 05 Oct 2025 12:33:11 +0000
Message-ID: <438127.rc2404463386@nixpkgs.nixlore.dev>
In-Reply-To: <438127.patch.d5a3bd3d7f27@nixpkgs.nixlore.dev>
References: <438127@nixpkgs.nixlore.dev> <438127.patch.d5a3bd3d7f27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438127#discussion_r2404463386
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sqm.nix b/nixos/modules/services/networking/sqm.nix
> @@ -0,0 +1,213 @@
> [...]
> +        enforcement queing.  In essence, sacrificing a small percentage of your
> +        bandwidth to make your overall experience better.
> +
> +        Enabling this really only makes sense when the host terminates
> +        one or more internet connections.
> +
> +        See https://github.com/tohojo/sqm-scripts for more details.
> +      '';

[`mkEnableOption`](https://github.com/NixOS/nixpkgs/blob/9c77b9ba26aacc00519ec0fad69fb29db5235378/lib/options.nix#L186-L193) is a bit quirky - it prepends "Whether to enable" to the description. You could do something like this instead (also fixed some typos and link):
```suggestion
      enable = (mkEnableOption "") // {
        description = ''
          Whether to enable Smart Queue Management (SQM).

          SQM provides a network a simplified Quality of Service (QoS) setup to help
          reduce jitter an latency of smaller, usually interactive flows,
          over larger flows which attempt to consume available bandwidth.

          SQM moves the point of congestion control away from upstream network
          devices such as modems, network termination unit or service provider traffic
          enforcement queuing. In essence, sacrificing a small percentage of your
          bandwidth to make your overall experience better.

          Enabling this really only makes sense when the host terminates
          one or more internet connections.

          See <https://github.com/tohojo/sqm-scripts> for more details.
        '';
       };
```
