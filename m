From: "PhiliPdB" <PhiliPdB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-drive-cli: init at 0.8.0
Date: Wed, 01 Jul 2026 20:44:53 +0000
Message-ID: <530138.rc3508935008@nixpkgs.nixlore.dev>
In-Reply-To: <530138.patch.731003ec4078@nixpkgs.nixlore.dev>
References: <530138@nixpkgs.nixlore.dev> <530138.patch.731003ec4078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530138#discussion_r3508935008
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-drive-cli/package.nix b/pkgs/by-name/pr/proton-drive-cli/package.nix
> @@ -0,0 +1,166 @@
> [...]
> +      --replace-fail '#!/usr/bin/env node' '#!${lib.getExe nodejs}'
> +
> +    runHook postConfigure
> +  '';
> +
> +  env.CLI_VERSION = finalAttrs.version;
> +  env.JS_VERSION = "0.16.0";
> +  env.CLI_APP_VERSION_NAME = "external-drive-proton_drive_cli";

With the [clarification from upstream](https://github.com/ProtonDriveApps/sdk/issues/36#issuecomment-4786094987) we would be allowed to call this `cli-drive-nixos`, which I think is better.
