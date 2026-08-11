From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libreqos: init at 2.2
Date: Tue, 11 Aug 2026 16:37:21 +0000
Message-ID: <549846.rc3759868975@nixpkgs.nixlore.dev>
In-Reply-To: <549846.patch.6ca8e3c272ec@nixpkgs.nixlore.dev>
References: <549846@nixpkgs.nixlore.dev> <549846.patch.6ca8e3c272ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549846#discussion_r3759868975
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/libreqos.nix b/nixos/modules/services/networking/libreqos.nix
> @@ -0,0 +1,181 @@
> [...]
> +  toml = pkgs.formats.toml { };
> +
> +  configFile = toml.generate "lqos.conf" cfg.settings;
> +in
> +{
> +  meta = {
> +    teams = [ lib.teams.ngi ];
> +    maintainers = with lib.maintainers; [ stepbrobd ];

nit: for one item inline the with
```suggestion
    maintainers = [ lib.maintainers.stepbrobd ];
```
