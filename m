From: "langsjo" <langsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] actions-languageserver: init at 0.3.61
Date: Wed, 01 Jul 2026 14:57:00 +0000
Message-ID: <477307.rc3506931174@nixpkgs.nixlore.dev>
In-Reply-To: <477307.patch.0f480b202262@nixpkgs.nixlore.dev>
References: <477307@nixpkgs.nixlore.dev> <477307.patch.0f480b202262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477307#discussion_r3506931174
X-GitHub-Login: langsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/actions-languageserver/package.nix b/pkgs/by-name/ac/actions-languageserver/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    owner = "actions";
> +    repo = "languageservices";
> +    tag = "release-v${finalAttrs.version}";
> +    hash = "sha256-VcDzj5+gGUNbcPu/yAdRbHGGJ3kn+keEWjk644g0kuY=";
> +    postFetch = ''
> +      ${lib.getExe npm-lockfile-fix} $out/package-lock.json
> +      substituteInPlace $out/package-lock.json $out/languageservice/package.json \
> +        --replace-fail '"rest-api-description": "github:github/rest-api-description"' '"rest-api-description": "^1.0.0"'

This currently uses this [stub npm package](https://www.npmjs.com/package/rest-api-description). I would say to use the real source, but the repo is 6G large and seems to work just fine without it, so this could probably be removed completely (in which case you'd also remove the .packages."node_modules/rest-api-description" key)
