From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/music-assistant: document how to provide service credentials
Date: Wed, 23 Sep 2026 21:21:54 +0000
Message-ID: <564869.rc4087433309@nixpkgs.nixlore.dev>
In-Reply-To: <564869@nixpkgs.nixlore.dev>
References: <564869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564869#discussion_r4087433309
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
> @@ -89,6 +91,16 @@ pythonPackages.buildPythonApplication (finalAttrs: {
> [...]
> +  # the source repository: upstream provisions them from the private music-assistant/appvars
> +  # repository during its release CI (see music_assistant/helpers/app_vars.py). They are
> +  # shipped inside the official release wheel, so fetch that and extract the app_secrets.json
> +  # to keep providers working out of the box.
> +  appSecrets = fetchurl {
> +    url = "https://github.com/music-assistant/server/releases/download/${finalAttrs.version}/music_assistant-${finalAttrs.version}-py3-none-any.whl";
> +    hash = "sha256-9ewYYaf3Sp4A/6auMafSrfApOtPq4mVz1qIfQRb6Jhc=";
> +  };

Or we just extract the file here in postFetch?
