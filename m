From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] paperless-ngx: refactor for easier overriding
Date: Sun, 17 May 2026 00:13:02 +0000
Message-ID: <517473.rc3253771492@nixpkgs.nixlore.dev>
In-Reply-To: <517473.rc3251838336@nixpkgs.nixlore.dev>
References: <517473@nixpkgs.nixlore.dev> <517473.rc3251838336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517473#discussion_r3253771492
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
> @@ -27,30 +27,35 @@
> [...]
> -          pname = "fido2";
> -          version = "1.2.0";
> -          hash = "sha256-45+VkgEi1kKD/aXlWB2VogbnBPpChGv6RmL4aqDTMzs=";
> +    packageOverrides =
> +      if pythonPackageOverrides != null then
> +        pythonPackageOverrides
> +      else
> +        final: prev: {

If a future version does not need them, we are going to remove it on an update. I don't want to go the route to be very generic and support all possible use cases.

> I suppose you could layer it; like final: prev: prev_prev: { ... } or something, with prev being the one with default overrides (fido2, django) and prev_prev being vanilla nixpkgs, so that it's opt-out rather than opt-in if that makes sense. Though that's also rather ugly

We could extend the top-level packageOverrides. I think we would need to use this pattern for that https://github.com/NixOS/nixpkgs/blob/bb7e5d8ac99f4b9d2527f2355e614d6bb0f3288d/pkgs/by-name/gi/git-sim/package.nix#L16
