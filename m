From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/routinator: Add support for reloading
Date: Thu, 26 Nov 2026 17:40:24 +0000
Message-ID: <545583.rc4711824438@nixpkgs.nixlore.dev>
In-Reply-To: <545583.patch.98d62bf6fbd0@nixpkgs.nixlore.dev>
References: <545583@nixpkgs.nixlore.dev> <545583.patch.98d62bf6fbd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545583#discussion_r4711824438
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/routinator.nix b/nixos/modules/services/networking/routinator.nix
> @@ -137,26 +137,31 @@ in
>    };
>  
>    config = mkIf cfg.enable {
> +
> +    environment.etc."routinator/routinator.conf".source = settingsFormat.generate "routinator.conf" (

My recommendation would be to pull the expression up into the let expression (L22) as

```nix
  configFile = settingsFormat.generate "routinator.conf" (filterAttrsRecursive (n: v: v != null) cfg.settings)
```

The reference will become much simpler then.
