From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/newt: fix cli args
Date: Mon, 22 Sep 2025 00:30:57 +0000
Message-ID: <444630.rc2366467628@nixpkgs.nixlore.dev>
In-Reply-To: <444630.patch.dedf2939ec88@nixpkgs.nixlore.dev>
References: <444630@nixpkgs.nixlore.dev> <444630.patch.dedf2939ec88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444630#discussion_r2366467628
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/newt.nix b/nixos/modules/services/networking/newt.nix
> @@ -6,39 +6,44 @@
> [...]
> -          "ERROR"
> -          "FATAL"
> -        ];
> -        default = "INFO";
> -        description = "The log level to use.";
> +      package = lib.mkPackageOption pkgs "fosrl-newt" { };
> +      settings = lib.mkOption {
> +        inherit type;

```suggestion
        inherit type;
        default = { };
        example = {
          endpoint = "pangolin.example.com";
          id = "8yfsghj438a20ol"
        };
```
