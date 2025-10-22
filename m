From: "koibtw" <koibtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] within: init at 1.1.4
Date: Wed, 22 Oct 2025 06:23:37 +0000
Message-ID: <450469.rc2450563307@nixpkgs.nixlore.dev>
In-Reply-To: <450469.rc2446473263@nixpkgs.nixlore.dev>
References: <450469@nixpkgs.nixlore.dev> <450469.rc2446473263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450469#discussion_r2450563307
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/within/package.nix b/pkgs/by-name/wi/within/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  stdenv,
> +}:
> +let
> +  pname = "within";
> +  version = "1.1.4";
> +  homepage = "https://github.com/sjmulder/within";
> +in
> +stdenv.mkDerivation {

oh, in that case, remove those variables and define `pname`, `version` and `src` in `mkDerivation`. if you want to use them outside of that (so `repo = $pname` for example), do either `rec` or `finalAttrs` if you need overrides
