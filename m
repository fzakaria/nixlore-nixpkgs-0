From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fmd-server: init module
Date: Mon, 28 Sep 2026 17:41:39 +0000
Message-ID: <553969.rc4125261539@nixpkgs.nixlore.dev>
In-Reply-To: <553969.patch.b737d5f5e79d@nixpkgs.nixlore.dev>
References: <553969@nixpkgs.nixlore.dev> <553969.patch.b737d5f5e79d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553969#discussion_r4125261539
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/fmd-server.nix b/nixos/modules/services/web-apps/fmd-server.nix
> @@ -0,0 +1,101 @@
> [...]
> +        Use this option to pass secrets.
> +      '';
> +      default = "";
> +      type = lib.types.oneOf [
> +        lib.types.path
> +        lib.types.str
> +      ];
> +    };

I don't love this tbh. What are your thoughts on adding `_secret` to settings, just like it's done in `services.immich`. For example:

```nix
{
  services.fmd-server.settings.RegistrationToken._secret = "/path/to/file";
}
```

This would require serializing the config as JSON instead of YAML (so we can use `utils.genJqSecretsReplacement`), but that seems file from my quick testing (because YAML is a superset of JSON).

There is already tooling for this, so it isn't a lot of work afaict.
