From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cc-wrapper: make availability warnings into errors
Date: Wed, 24 Sep 2025 20:35:07 +0000
Message-ID: <445119.rc2377016495@nixpkgs.nixlore.dev>
In-Reply-To: <445119.patch.aef75df9ee70@nixpkgs.nixlore.dev>
References: <445119@nixpkgs.nixlore.dev> <445119.patch.aef75df9ee70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445119#discussion_r2377016495
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moltenvk/package.nix b/pkgs/by-name/mo/moltenvk/package.nix
> @@ -103,6 +110,9 @@ stdenv.mkDerivation (finalAttrs: {
>      ++ lib.optional enablePrivateAPIUsage "-DMVK_USE_METAL_PRIVATE_API=1"
>    );
>  
> +  # MoltenVK does its own checks for availability by probing the version at runtime and checking the MSL version.
> +  allowUnguardedAvailability = true;

So this could be:

```suggestion
  # MoltenVK does its own checks for availability by probing the version at runtime and checking the MSL version.
  env.NIX_CFLAGS_COMPILE = "-Wno-error=unguarded-availability";
```

…which is also nice because it’s more discoverable from the compiler error message, and because we can send a change upstream to MoltenVK to set `-Wno-unguarded-availability` or at least `-Wno-error=unguarded-availability` – clearly those are just noise for them anyway, so explicitly disabling them makes sense and avoids needing any special changes in Nixpkgs.
