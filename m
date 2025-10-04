From: "leonm1" <leonm1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-matter-server: bundle dashboard
Date: Sat, 04 Oct 2025 12:00:32 +0000
Message-ID: <446981.rc2403937242@nixpkgs.nixlore.dev>
In-Reply-To: <446981.rc2387900543@nixpkgs.nixlore.dev>
References: <446981@nixpkgs.nixlore.dev> <446981.rc2387900543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446981#discussion_r2403937242
X-GitHub-Login: leonm1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-matter-server/default.nix b/pkgs/development/python-modules/python-matter-server/default.nix
> @@ -52,83 +62,132 @@ let
> [...]
> +
> +      npmDepsHash = "sha256-IgI1H3VlTq66duplVQqL67SpgxPF2MOowDn+ICMXCik=";
> +
> +      prePatch = ''
> +        ${pythonWithChip}/bin/python scripts/generate_descriptions.py
> +
> +        # cd before the patch phase sets up the npm install hook to find the package.json.
> +        cd "dashboard"

I expanded the comment, but the scripts/generate_descriptions.py currently outputs to the repo's src tree layout, and would need to be patched if we used sourceRoot.
