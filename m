From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] airlock: init at 1.3.0, nixos/airlock: init module
Date: Sun, 27 Sep 2026 15:54:49 +0000
Message-ID: <558423.rc4115981905@nixpkgs.nixlore.dev>
In-Reply-To: <558423.patch.c2f1008b2770@nixpkgs.nixlore.dev>
References: <558423@nixpkgs.nixlore.dev> <558423.patch.c2f1008b2770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558423#discussion_r4115981905
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/airlock.nix b/nixos/modules/services/display-managers/airlock.nix
> @@ -0,0 +1,128 @@
> [...]
> +  config = lib.mkIf cfg.enable {
> +    assertions = [
> +      {
> +        assertion = (config.users.users.${user} or { }) != { };
> +        message = "airlock: user ${user} does not exist. Please create it before referencing it.";
> +      }
> +    ];
> +

```suggestion
```
Just create the user in the module
