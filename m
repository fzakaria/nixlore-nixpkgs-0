From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-greeter: apply upstream patch for security hardening
Date: Fri, 13 Mar 2026 20:24:59 +0000
Message-ID: <499524.rc2933597849@nixpkgs.nixlore.dev>
In-Reply-To: <499524.rc2932962658@nixpkgs.nixlore.dev>
References: <499524@nixpkgs.nixlore.dev> <499524.rc2932962658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499524#discussion_r2933597849
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-greeter/package.nix b/pkgs/by-name/co/cosmic-greeter/package.nix
> @@ -29,7 +30,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +  cargoHash = "sha256-J5ycaeKZsEBPcI9JH8bHsOAcXXwcx/D21GlVhJZbGwM=";
> +
> +  patches = [
> +    (fetchpatch {
> +      # https://github.com/pop-os/cosmic-greeter/pull/426
> +      name = "security-hardening.patch";
> +      url = "https://github.com/pop-os/cosmic-greeter/commit/6049b50f8984f98c2c61117d86b9f6f9befc9300.patch";
> +      hash = "sha256-CGoe1qTvmBx+zs8W0bfNOYLwohmosbBSnvIcyAC214w=";

IIRC fetchpatch2 uses a newer version of patchutils to normalize the patch, fetchpatch uses an specific and old version of patchutils.

fetchpatch2 is preferred

https://github.com/NixOS/nixpkgs/blob/34d58868b1bf38fbba57d9ef3037455cd4adc521/pkgs/README.md?plain=1#L613-L632
