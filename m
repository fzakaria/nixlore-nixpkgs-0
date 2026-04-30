From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/authelia: Make secrets available to the service even if not readable by the authelia user
Date: Thu, 30 Apr 2026 00:37:46 +0000
Message-ID: <514097.rc3164997496@nixpkgs.nixlore.dev>
In-Reply-To: <514097.patch.1df2a4c72930@nixpkgs.nixlore.dev>
References: <514097@nixpkgs.nixlore.dev> <514097.patch.1df2a4c72930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514097#discussion_r3164997496
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/authelia.nix b/nixos/modules/services/security/authelia.nix
> @@ -373,21 +369,27 @@ in
> [...]
> -            })
> -            // instance.environmentVariables;
> +          environment = {
> +            X_AUTHELIA_CONFIG_FILTERS = lib.mkIf (oidcJwksConfigFile != [ ]) "template";
> +          }
> +          // (lib.concatMapAttrs (k: v: {
> +            ${v} = "%d/${k}";
> +          }) nonNullSecretsEnvMap)

```suggestion
          // lib.mapAttrs (_: v: "%d/${v}") nonNullEnvSecretsMap
```
If you don't want to switch the order of `nonNullSecretsEnvMap` to `nonNullSecretsEnvMap`, using `lib.mapAttrs'` instead of `lib.concatMapAttrs` would still be preferable since we don't need any fan out here.
