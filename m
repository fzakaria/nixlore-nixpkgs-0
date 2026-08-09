From: "renesat" <renesat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mautrix-telegram: migrate to Go-based bridgev2 bridge
Date: Sun, 09 Aug 2026 18:38:49 +0000
Message-ID: <510662.rc3744832005@nixpkgs.nixlore.dev>
In-Reply-To: <510662.patch.61a0ad6c20b7@nixpkgs.nixlore.dev>
References: <510662@nixpkgs.nixlore.dev> <510662.patch.61a0ad6c20b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510662#discussion_r3744832005
X-GitHub-Login: renesat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-telegram.nix b/nixos/modules/services/matrix/mautrix-telegram.nix
> @@ -177,83 +178,81 @@ in
> [...]
> +      ''
> +      +
> +        # Only substitute environment variables directly if we are using the
> +        # Python version, otherwise the Go version will load these itself
> +        (optionalString isPythonVersion ''
> +          # substitute the settings file by environment variables
> +          # in this case read from EnvironmentFile
> +          test -f '${settingsFile}' && rm -f '${settingsFile}'

Here you are trying to remove the file from the Nix store :)
I think you forgot to rename it to 'runtimeSettingsFile'.

```suggestion
          test -f '${runtimeSettingsFile}' && rm -f '${runtimeSettingsFile}'
```
