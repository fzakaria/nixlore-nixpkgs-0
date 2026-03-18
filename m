From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/goupile: init; goupile: init at 3.12.1
Date: Wed, 18 Mar 2026 11:41:12 +0000
Message-ID: <470416.rc2952812975@nixpkgs.nixlore.dev>
In-Reply-To: <470416.patch.7203310af608@nixpkgs.nixlore.dev>
References: <470416@nixpkgs.nixlore.dev> <470416.patch.7203310af608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470416#discussion_r2952812975
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/goupile/default.nix b/nixos/tests/web-apps/goupile/default.nix
> @@ -0,0 +1,151 @@
> [...]
> +      services.xserver.enable = true;
> +      test-support.displayManager.auto.user = "alice";
> +
> +      virtualisation.forwardPorts = map (port: {
> +        from = "host";
> +        host.port = port;
> +        guest.port = port;
> +      }) [ port ];

I don't see why use map for a list with just one element.

```suggestion
      virtualisation.forwardPorts = [
        {
          from = "host";
          host.port = port;
          guest.port = port;
        }
      ];
```
