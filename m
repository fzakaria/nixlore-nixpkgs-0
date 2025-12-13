From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sfizz-ui: new package, to reflect the upstream split of sfizz
Date: Sat, 13 Dec 2025 10:40:45 +0000
Message-ID: <457744.rc2616226777@nixpkgs.nixlore.dev>
In-Reply-To: <457744.patch.fb4873ffb8db@nixpkgs.nixlore.dev>
References: <457744@nixpkgs.nixlore.dev> <457744.patch.fb4873ffb8db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457744#discussion_r2616226777
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sf/sfizz-ui/package.nix b/pkgs/by-name/sf/sfizz-ui/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "sfztools";
> +    repo = "sfizz-ui";
> +    # we need to include https://github.com/sfztools/sfizz-ui/commit/9ce7fac3544406dfc3de66d4848bab2c72ec97af
> +    # otherwise it doesn't compile:
> +    rev = "93da042624117da7c722a237d540a058cb629df0";
> +    hash = "sha256-LuxgMP97+VcYaWNF1315wot099+khShgqjOTQG3WyjU=";
> +    fetchSubmodules = true;

Nit: put `fetchSubmodules = true;` above `hash = ...;` as it technically impacts the hash.

Also, add a comment above `fetchSubmodules = true;` to explain why it is necessary.
