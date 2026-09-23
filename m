From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/music-assistant: document how to provide service credentials
Date: Wed, 23 Sep 2026 16:32:25 +0000
Message-ID: <564869.rc4084814865@nixpkgs.nixlore.dev>
In-Reply-To: <564869@nixpkgs.nixlore.dev>
References: <564869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564869#discussion_r4084814865
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
> @@ -131,25 +142,37 @@ pythonPackages.buildPythonApplication (finalAttrs: {
> [...]
> +        python3 - "${finalAttrs.appSecrets}" <<'PY'
> +    import sys
> +    import zipfile
> +
> +    wheel = sys.argv[1]
> +    with zipfile.ZipFile(wheel) as archive:
> +        archive.extract("music_assistant/helpers/app_secrets.json", ".")
> +    PY

Why not use `unzip`?

```
unzip "${finalAttrs.appSecrets}" music_assistant/helpers/app_secrets.json
```
