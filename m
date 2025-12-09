From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] commandbox: init at 6.2.1
Date: Tue, 09 Dec 2025 01:30:55 +0000
Message-ID: <468885.rc2600728817@nixpkgs.nixlore.dev>
In-Reply-To: <468885.patch.7a4d2af9c20b@nixpkgs.nixlore.dev>
References: <468885@nixpkgs.nixlore.dev> <468885.patch.7a4d2af9c20b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468885#discussion_r2600728817
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/commandbox/package.nix b/pkgs/by-name/co/commandbox/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  makeWrapper,
> +  jdk11_headless,
> +}:
> +
> +let
> +  version = "6.2.1";
> +in
> +stdenvNoCC.mkDerivation rec {

```suggestion
stdenvNoCC.mkDerivation (finalAttrs: {
```
`finalAttrs` should be preferred nowadays (#315337), `let` and `rec` also shouldn't be mixed like this
