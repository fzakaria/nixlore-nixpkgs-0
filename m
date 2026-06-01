From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parados: init at 2.26
Date: Mon, 01 Jun 2026 09:57:18 +0000
Message-ID: <526588.rc3333228895@nixpkgs.nixlore.dev>
In-Reply-To: <526588.patch.479f33b26934@nixpkgs.nixlore.dev>
References: <526588@nixpkgs.nixlore.dev> <526588.patch.479f33b26934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526588#discussion_r3333228895
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/parados/package.nix b/pkgs/by-name/pa/parados/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  pname = "parados";
> +  version = "2.26";
> +  src = fetchFromGitHub {
> +    owner = "uint23";
> +    repo = "parados";
> +    rev = "r1.0";
> +    hash = "sha256-NcMIW0XLk9f/jz8PUKExls7kOiW0hdnivkGNBwRQyxo=";
> +  };

It's really odd that there is only a release tagged "r1.0" but `parados -v` outputs `parados v2.26-r1.0-19-g053c1e1`. You can't really use the standard `tag = "v${finalAttrs.version}"
```suggestion
stdenv.mkDerivation {
  pname = "parados";
  version = "2.26";
  src = fetchFromGitHub {
    owner = "uint23";
    repo = "parados";
    tag = "r1.0";
    hash = "sha256-NcMIW0XLk9f/jz8PUKExls7kOiW0hdnivkGNBwRQyxo=";
  };
```
