From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/music-assistant: document how to provide service credentials
Date: Wed, 30 Sep 2026 11:31:21 +0000
Message-ID: <564869.rc4144076727@nixpkgs.nixlore.dev>
In-Reply-To: <564869@nixpkgs.nixlore.dev>
References: <564869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564869#discussion_r4144076727
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
> @@ -89,6 +93,22 @@ pythonPackages.buildPythonApplication (finalAttrs: {
> [...]
> +    recursiveHash = true;
> +    nativeBuildInputs = [
> +      unzip
> +    ];
> +    postFetch = ''
> +      unzip "$downloadedFile" music_assistant/helpers/app_secrets.json -d "$out"
> +    '';
> +    hash = "sha256-cTH0b5kNanrpCekKyQJzKVuIR/fYbgf8RCHuDsT5aho=";

We should probably add the package with the option enabled explcitilyto passthru, to make sure the hash is up-to-date.
