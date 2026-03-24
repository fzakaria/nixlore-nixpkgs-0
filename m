From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright-cli: init at 0.1.1
Date: Tue, 24 Mar 2026 03:06:20 +0000
Message-ID: <490230.rc2978717505@nixpkgs.nixlore.dev>
In-Reply-To: <490230.patch.391fc2d71a73@nixpkgs.nixlore.dev>
References: <490230@nixpkgs.nixlore.dev> <490230.patch.391fc2d71a73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490230#discussion_r2978717505
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/playwright-cli/package.nix b/pkgs/by-name/pl/playwright-cli/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +buildNpmPackage rec {
> +  pname = "playwright-cli";
> +  version = "0.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "microsoft";
> +    repo = "playwright-cli";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
Use tag instead of rev when fetching a tagged release. rev is ambiguous when a repository has both a branch and a tag with the same name, whereas tag internally resolves to refs/tags/<name>.

> If you need to fetch a tag however, you should prefer to use the tag parameter which achieves this in a safer way with less boilerplate.
https://github.com/NixOS/nixpkgs/blob/master/doc/build-helpers/fetchers.chapter.md#fetchfromgithub-fetchfromgithub
