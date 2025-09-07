From: "vog" <vog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postcss-cli: init at 11.0.1
Date: Sun, 07 Sep 2025 15:29:41 +0000
Message-ID: <440967.rc2328730752@nixpkgs.nixlore.dev>
In-Reply-To: <440967.patch.f8f1ef28dc78@nixpkgs.nixlore.dev>
References: <440967@nixpkgs.nixlore.dev> <440967.patch.f8f1ef28dc78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440967#discussion_r2328730752
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/postcss-cli/package.nix b/pkgs/by-name/po/postcss-cli/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +buildNpmPackage (finalAttrs: {
> +  pname = "postcss-cli";
> +  version = "11.0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "postcss";
> +    repo = "postcss-cli";
> +    tag = finalAttrs.version;

I'd recommend to not use the `finalAttrs` pattern here, and instead just declare the version number on top of the buildNpmPackage call:

```
let
 version = "11.0.1";
in
buildNpmPackage {
...
```
