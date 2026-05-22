From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: change run name to distinguish between different kinds of tests
Date: Fri, 22 May 2026 08:47:14 +0000
Message-ID: <522948.rc3287128210@nixpkgs.nixlore.dev>
In-Reply-To: <522948.patch.9e0eff34c521@nixpkgs.nixlore.dev>
References: <522948@nixpkgs.nixlore.dev> <522948.patch.9e0eff34c521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522948#discussion_r3287128210
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/run.nix b/nixos/lib/testing/run.nix
> @@ -150,7 +150,18 @@ in
> [...]
> +            inherit (config.driverConfiguration) containers vms;
> +            kind =
> +              if containers != { } && vms != { } then
> +                "container-and-vm"
> +              else if containers != { } then
> +                "container"
> +              else
> +                "vm";

Sorry, couldn't help myself:

```suggestion
            kind =
              lib.concatStringsSep "-and-" ((lib.optional (containers != { }) "container") ++ (lib.optional (vms != {}) "vm"));
```

Not saying this is better. Feel free to disregard.
