From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gridcoin-research: 5.4.9.0 -> 5.5.0.0
Date: Sat, 02 May 2026 18:41:12 +0000
Message-ID: <506438.rc3177059705@nixpkgs.nixlore.dev>
In-Reply-To: <506438.patch.f6498328fca8@nixpkgs.nixlore.dev>
References: <506438@nixpkgs.nixlore.dev> <506438.patch.f6498328fca8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506438#discussion_r3177059705
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gridcoin-research/package.nix b/pkgs/by-name/gr/gridcoin-research/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +  withGui ? true,
> +  withDbus ? withGui,
> +  withQrencode ? withGui,
> +  withUpnp ? false,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "gridcoin-research" + lib.optionalString (!withGui) "d";

Not blocking but I'd prefer to be less clever here:
```suggestion
  pname = if withGui then "gridcoin-research" else "gridcoin-researchd";;
```
