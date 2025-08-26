From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amd-debug-tools: init at 0.2.8
Date: Tue, 26 Aug 2025 01:21:29 +0000
Message-ID: <436966.rc2299487531@nixpkgs.nixlore.dev>
In-Reply-To: <436966.r3153496790@nixpkgs.nixlore.dev>
References: <436966@nixpkgs.nixlore.dev> <436966.r3153496790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436966#discussion_r2299487531
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amd-debug-tools/default.nix b/pkgs/by-name/am/amd-debug-tools/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  disabled = python3Packages.pythonOlder "3.7";
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail ', "setuptools-git-versioning>=2.0,<3"' ""
> +  '';
> +
> +  meta = with lib; {

Lets move the `with lib;` to only be on small expression, as this will avoid common pitfalls and improve eval time at large scale
