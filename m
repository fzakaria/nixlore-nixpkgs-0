From: "renesat" <renesat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mautrix-telegram: migrate to Go-based bridgev2 bridge
Date: Sun, 09 Aug 2026 18:27:28 +0000
Message-ID: <510662.rc3744795481@nixpkgs.nixlore.dev>
In-Reply-To: <510662.patch.61a0ad6c20b7@nixpkgs.nixlore.dev>
References: <510662@nixpkgs.nixlore.dev> <510662.patch.61a0ad6c20b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510662#discussion_r3744795481
X-GitHub-Login: renesat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-telegram.nix b/nixos/modules/services/matrix/mautrix-telegram.nix
> @@ -177,83 +178,81 @@ in
> [...]
> +          # in this case read from EnvironmentFile
> +          test -f '${settingsFile}' && rm -f '${settingsFile}'
> +          ${getExe pkgs.envsubst} \
> +            -o '${runtimeSettingsFile}' \
> +            -i '${settingsFile}'
> +        '')
> +      + (optionalString (!isPythonVersion) "cp ${settingsFile} ${runtimeSettingsFile}")
> +      + ''

Why are you removing envsubst? We need it for example for ENCRYPTION_PICKLE_KEY:

```nix
services.mautrix-telegram = {
  settings = {
    encryption = {
      pickle_key = "$MAUTRIX_TELEGRAM_ENCRYPTION_PICKLE_KEY";
      ...
    };
    ...
  };
  ...
};
```

Maybe do preStart like in mautrix-whatsapp (already go version): https://github.com/NixOS/nixpkgs/blob/eb14681ee6e3e73a7c51564d512fc814d45e3059/nixos/modules/services/matrix/mautrix-whatsapp.nix#L200-L232
