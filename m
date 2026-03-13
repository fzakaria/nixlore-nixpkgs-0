From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-greeter: apply upstream patch for security hardening
Date: Fri, 13 Mar 2026 18:06:44 +0000
Message-ID: <499524.rc2932962658@nixpkgs.nixlore.dev>
In-Reply-To: <499524.patch.64db9dd59be4@nixpkgs.nixlore.dev>
References: <499524@nixpkgs.nixlore.dev> <499524.patch.64db9dd59be4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499524#discussion_r2932962658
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

```suggestion
    (fetchpatch2 {
      # https://github.com/pop-os/cosmic-greeter/pull/426
      name = "security-hardening.patch";
      url = "https://github.com/pop-os/cosmic-greeter/commit/6049b50f8984f98c2c61117d86b9f6f9befc9300.patch?full_index=1";
      hash = "sha256-CGoe1qTvmBx+zs8W0bfNOYLwohmosbBSnvIcyAC214w=";
```
