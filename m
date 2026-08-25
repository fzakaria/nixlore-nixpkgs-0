From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] greenlight: init at 3.8.2.4; nixos/greenlight: init
Date: Tue, 25 Aug 2026 13:21:26 +0000
Message-ID: <550046.rc3853380377@nixpkgs.nixlore.dev>
In-Reply-To: <550046.patch.24673210d004@nixpkgs.nixlore.dev>
References: <550046@nixpkgs.nixlore.dev> <550046.patch.24673210d004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550046#discussion_r3853380377
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/greenlight.nix b/nixos/modules/services/web-apps/greenlight.nix
> @@ -0,0 +1,584 @@
> [...]
> +      '';
> +  };
> +
> +  defaultServiceConfig = {
> +    User = cfg.user;
> +    Group = cfg.group;
> +    WorkingDirectory = "${cfg.package}";
> +    StateDirectory = cfg.stateDir;

this takes relative name

```suggestion
    StateDirectory = "greenlight";
```

https://github.com/search?q=lang%3Anix+repo%3Anixos%2Fnixpkgs+StateDirectory+%3D&type=code

maybe the cfg.stateDir should be dropped
