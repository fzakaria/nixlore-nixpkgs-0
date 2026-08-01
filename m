From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] portmaster: init at 2.2.1; nixos/portmaster: init
Date: Sat, 01 Aug 2026 00:29:11 +0000
Message-ID: <442904.rc3694108318@nixpkgs.nixlore.dev>
In-Reply-To: <442904.patch.1191021a7a48@nixpkgs.nixlore.dev>
References: <442904@nixpkgs.nixlore.dev> <442904.patch.1191021a7a48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442904#discussion_r3694108318
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/portmaster.nix b/nixos/modules/services/networking/portmaster.nix
> @@ -0,0 +1,911 @@
> [...]
> +      if resolution.error != null then "`${logicalName}`: ${resolution.error}" else null
> +    ) profileResolutions
> +  );
> +
> +  mkProfilePayload = profileCfg: {
> +    type = "profile";
> +    source = "local";
> +    inherit (profileCfg) name;

Allow specifying prefix for module-managed profiles. This is really useful to quickly distinguish between custom and managed profiles.

```suggestion
    name = cfg.profilePrefix + profileCfg.name;
```

`profilePrefix` should be "" by default.
