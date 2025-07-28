From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nsw-fuel-api-client: init at 1.1.3
Date: Mon, 28 Jul 2025 22:32:01 +0000
Message-ID: <428927.rc2237972253@nixpkgs.nixlore.dev>
In-Reply-To: <428927.patch.c31f1605ab69@nixpkgs.nixlore.dev>
References: <428927@nixpkgs.nixlore.dev> <428927.patch.c31f1605ab69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428927#discussion_r2237972253
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nsw-fuel-api-client/default.nix b/pkgs/development/python-modules/nsw-fuel-api-client/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  pname = "nsw-fuel-api-client";
> +  version = "1.1.3";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "nickw444";
> +    repo = "nsw-fuel-api-client";
> +    rev = version;

```suggestion
    tag = version;
```

The difference is `version` vs `ref/tags/version`. And in the case of branch-tag confusion this is the proper escape we want to always apply.
