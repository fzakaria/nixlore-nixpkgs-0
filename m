From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodebb: init at 4.15.1
Date: Mon, 31 Aug 2026 11:59:29 +0000
Message-ID: <556079.rc3894218570@nixpkgs.nixlore.dev>
In-Reply-To: <556079@nixpkgs.nixlore.dev>
References: <556079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556079#discussion_r3894218570
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nodebb.nix b/nixos/tests/nodebb.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +  nodes.machine =
> +    { pkgs, ... }:
> +    {
> +      virtualisation.memorySize = 3072;
> +
> +      environment.systemPackages = [ pkgs.python3 ];
> +      environment.etc."nodebb-api.py".source = ./nodebb-api.py;

does this have to be put at a specific location?

maybe

```py
machine.succeed("${pkgs.python3.interpreter} ${./nodebb-api.py} setup")
```

is better?
