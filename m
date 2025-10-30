From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minhtml: 0.16.4 -> 0.18.1
Date: Thu, 30 Oct 2025 11:42:28 +0000
Message-ID: <456236.rc2477764895@nixpkgs.nixlore.dev>
In-Reply-To: <456236.patch.5516393ce39a@nixpkgs.nixlore.dev>
References: <456236@nixpkgs.nixlore.dev> <456236.patch.5516393ce39a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456236#discussion_r2477764895
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minhtml/package.nix b/pkgs/by-name/mi/minhtml/package.nix
> @@ -1,36 +1,19 @@
> [...]
> -  src = fetchFromGitHub {
> -    owner = "wilsonzlin";
> -    repo = "minify-html";
> -    tag = "v${finalAttrs.version}";
> -    hash = "sha256-SoCSHhgTLfztSfvzxxpZn/nQpXbKlkE4iiP0YZ0MVjY=";
> +  # Upstream does not include a lock file
> +  src = fetchCrate {
> +    inherit (finalAttrs) pname version;

I recommend avoiding inheritance of `pname` in `fetchCrate`.
They are currently the same, but they could potentially become desynchronized from nixpkgs and external ecosystems.
I made this mistake before and fixed my maintained package in https://github.com/NixOS/nixpkgs/commit/fb67d037a6a3d6b4a4f532648a4e32e5a1747a69.

For example: https://github.com/NixOS/nixpkgs/blob/bffec9a322718dea103b7f0f9c7a8040f717f63b/pkgs/by-name/ru/rust-petname/package.nix#L8-L13

ref: `https://github.com/NixOS/nixpkgs/issues/277994`
