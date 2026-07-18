From: "VlaDexa" <VlaDexa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mautrix-telegram: migrate to Go-based bridgev2 bridge
Date: Sat, 18 Jul 2026 07:20:51 +0000
Message-ID: <510662.rc3607880858@nixpkgs.nixlore.dev>
In-Reply-To: <510662.patch.61a0ad6c20b7@nixpkgs.nixlore.dev>
References: <510662@nixpkgs.nixlore.dev> <510662.patch.61a0ad6c20b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510662#discussion_r3607880858
X-GitHub-Login: VlaDexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-telegram.nix b/nixos/modules/services/matrix/mautrix-telegram.nix
> @@ -177,83 +178,81 @@ in
> [...]
> +          test -f '${settingsFile}' && rm -f '${settingsFile}'
> +          ${getExe pkgs.envsubst} \
> +            -o '${runtimeSettingsFile}' \
> +            -i '${settingsFile}'
> +        '')
> +      + (optionalString (!isPythonVersion) "cp ${settingsFile} ${runtimeSettingsFile}")
> +      + ''
>          # generate the appservice's registration file if absent

doesn't generate a new line and causes syntax errors in the resulting shell file
