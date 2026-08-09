From: "renesat" <renesat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mautrix-telegram: migrate to Go-based bridgev2 bridge
Date: Sun, 09 Aug 2026 18:31:50 +0000
Message-ID: <510662.rc3744807016@nixpkgs.nixlore.dev>
In-Reply-To: <510662.rc3744795481@nixpkgs.nixlore.dev>
References: <510662@nixpkgs.nixlore.dev> <510662.rc3744795481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510662#discussion_r3744807016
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

Yes, as I understand you change EnvironmentFile, but it's a bit confusing if different mautrix bridges have a different interface. This may be useful, but then you need to change all the modules
