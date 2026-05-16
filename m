From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] paperless-ngx: refactor for easier overriding
Date: Sat, 16 May 2026 14:13:43 +0000
Message-ID: <517473.rc3252917844@nixpkgs.nixlore.dev>
In-Reply-To: <517473.rc3251838336@nixpkgs.nixlore.dev>
References: <517473@nixpkgs.nixlore.dev> <517473.rc3251838336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517473#discussion_r3252917844
X-GitHub-Login: kilyanni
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

I did that on purpose, so that if a future version no longer requires them it's easy to drop them. Though I agree that it's ugly.

I suppose you could layer it; like `final: prev: prev_prev: { ... }` or something, with prev being the one with default overrides (fido2, django) and prev_prev being vanilla nixpkgs, so that it's opt-out rather than opt-in if that makes sense. Though that's also rather ugly
