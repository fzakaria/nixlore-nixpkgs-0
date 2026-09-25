From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/music-assistant: document how to provide service credentials
Date: Fri, 25 Sep 2026 08:33:12 +0000
Message-ID: <564869.rc4102715902@nixpkgs.nixlore.dev>
In-Reply-To: <564869@nixpkgs.nixlore.dev>
References: <564869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564869#discussion_r4102715902
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
> @@ -89,6 +91,22 @@ pythonPackages.buildPythonApplication (finalAttrs: {
> [...]
> +    nativeBuildInputs = [
> +      unzip
> +    ];
> +    postFetch = ''
> +      unzip "$downloadedFile" music_assistant/helpers/app_secrets.json -d "$out"
> +    '';
> +    hash = "sha256-cTH0b5kNanrpCekKyQJzKVuIR/fYbgf8RCHuDsT5aho=";
> +  };

I am a little concerned about licensing here. The only "terms and conditions" for this file I could find is this comment in the code:

https://github.com/music-assistant/server/blob/6e7efc8be4bb73565cfd000e06f3ce24089f5870/music_assistant/helpers/app_vars.py#L16-L31

We should at least ask upstream, if this is okay, before doing this. Otherwise we might have to issue our own API keys.
