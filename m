From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/authelia: Make secrets available to the service even if not readable by the authelia user
Date: Thu, 30 Apr 2026 00:40:30 +0000
Message-ID: <514097.rc3165007519@nixpkgs.nixlore.dev>
In-Reply-To: <514097.patch.1df2a4c72930@nixpkgs.nixlore.dev>
References: <514097@nixpkgs.nixlore.dev> <514097.patch.1df2a4c72930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514097#discussion_r3165007519
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/authelia.nix b/nixos/modules/services/security/authelia.nix
> @@ -399,6 +401,12 @@ in
>              StateDirectory = autheliaName instance.name;
>              StateDirectoryMode = "0700";
>  
> +            LoadCredential =
> +              lib.optional (
> +                instance.secrets.oidcIssuerPrivateKeyFile != null
> +              ) "oidcIssuerPrivateKeyFile:${instance.secrets.oidcIssuerPrivateKeyFile}"
> +              ++ lib.map (k: "${k}:${instance.secrets.${k}}") (lib.attrNames nonNullSecretsEnvMap);

Better to use a single `lib` function here I think.
```suggestion
              ++ lib.mapAttrsToList (_: v: "${v}:${instance.secrets.${v}}") nonNullEnvSecretsMap;
```
