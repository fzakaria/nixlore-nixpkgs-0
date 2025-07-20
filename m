From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discord: Add update script which updates all variants
Date: Sun, 20 Jul 2025 14:53:25 +0000
Message-ID: <426948.rc2217851387@nixpkgs.nixlore.dev>
In-Reply-To: <426948.patch.cd0302fe37df@nixpkgs.nixlore.dev>
References: <426948@nixpkgs.nixlore.dev> <426948.patch.cd0302fe37df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426948#discussion_r2217851387
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
> @@ -87,14 +88,57 @@ let
>    };
>    package = if stdenv.hostPlatform.isLinux then ./linux.nix else ./darwin.nix;
>  
> +  updateScript = writeScript "discord-update-all-script" ''
> +    #!/usr/bin/env nix-shell
> +    #!nix-shell -i bash -p git
> +    set -x

Maybe add `set -euo pipefail`, too, to prevent silent errors?
