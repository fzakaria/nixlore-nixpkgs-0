From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.20.7 -> 0.21.0
Date: Fri, 17 Apr 2026 23:12:57 +0000
Message-ID: <510949.rc3103786431@nixpkgs.nixlore.dev>
In-Reply-To: <510949.patch.4c4a4ee68ffd@nixpkgs.nixlore.dev>
References: <510949@nixpkgs.nixlore.dev> <510949.patch.4c4a4ee68ffd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510949#discussion_r3103786431
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -187,9 +188,17 @@ goBuild (finalAttrs: {
> [...]
>  
>    # replace inaccurate version number with actual release version
> +  # and replace core utils tools from their FHS location to nix store
>    postPatch = ''
>      substituteInPlace version/version.go \
>        --replace-fail 0.0.0 '${finalAttrs.version}'
> +    substituteInPlace cmd/launch/openclaw_test.go \
> +      --replace-fail '/bin/mkdir' '${coreutils}/bin/mkdir}' \

```suggestion
      --replace-fail '/bin/mkdir' '${coreutils}/bin/mkdir' \
``
