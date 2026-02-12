From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] remarkable-remember: init at 1.8.2
Date: Thu, 12 Feb 2026 12:22:16 +0000
Message-ID: <489765.rc2798598701@nixpkgs.nixlore.dev>
In-Reply-To: <489765.patch.190dc84a8f9a@nixpkgs.nixlore.dev>
References: <489765@nixpkgs.nixlore.dev> <489765.patch.190dc84a8f9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489765#discussion_r2798598701
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/remarkable-remember/package.nix b/pkgs/by-name/re/remarkable-remember/package.nix
> @@ -0,0 +1,31 @@
> +{
> +  fetchFromGitHub,
> +  buildDotnetModule,
> +  lib,
> +  ...
> +}:
> +
> +buildDotnetModule rec {

Lets use `finalAttrs` nixpkgs pattern instead of `rec` to avoid its drawbacks!
- #315337

```suggestion
buildDotnetModule (finalAttrs: {
```
