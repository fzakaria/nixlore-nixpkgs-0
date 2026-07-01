From: "langsjo" <langsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] actions-languageserver: init at 0.3.61
Date: Wed, 01 Jul 2026 14:42:44 +0000
Message-ID: <477307.rc3506833927@nixpkgs.nixlore.dev>
In-Reply-To: <477307.patch.0f480b202262@nixpkgs.nixlore.dev>
References: <477307@nixpkgs.nixlore.dev> <477307.patch.0f480b202262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477307#discussion_r3506833927
X-GitHub-Login: langsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/actions-languageserver/package.nix b/pkgs/by-name/ac/actions-languageserver/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    postFetch = ''
> +      ${lib.getExe npm-lockfile-fix} $out/package-lock.json
> +      substituteInPlace $out/package-lock.json $out/languageservice/package.json \
> +        --replace-fail '"rest-api-description": "github:github/rest-api-description"' '"rest-api-description": "^1.0.0"'
> +    '';
> +  };
> +
> +  nodejs = nodejs_22;

Any reason to specify the nodejs version?
