From: "aMOPel" <aMOPel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] fetchDenoDeps: init
Date: Wed, 10 Dec 2025 10:45:59 +0000
Message-ID: <453904.rc2606143410@nixpkgs.nixlore.dev>
In-Reply-To: <453904.rc2604475811@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev> <453904.rc2604475811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904#discussion_r2606143410
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/deno/fetch-deno-deps/default.nix b/pkgs/build-support/deno/fetch-deno-deps/default.nix
> @@ -0,0 +1,226 @@
> [...]
> +
> +  transformDenoLock =
> +    {
> +      denoLock,
> +    }:
> +    lib.extendMkDerivation {
> +      constructDrv = stdenvNoCC.mkDerivation;
> +      extendDrvArgs =

what I am unsure about, is what args that I define should be overridable.

I am kinda torn between two extremes:
Either make everything overridable or make as little as possible overridable.

When I constrain what is overridable it is obscure to the user, what things are overridable and what things aren't.
They will end up sifting through the source, to figure out why some args they pass are seemingly ignored. 

```diff
+ users aren't able to break things by accident
- users can't adapt the code to their unforeseen edge case
- which things are overridable and how is obscure to the user
```

When I don't constrain what is overridable, the user can easily break everything and ends up sifting through the source, too.

```diff
- users could break things by accident
+ users have full power over the derivation and can change everything
```

and trying to strike a balance just ends up with a confusing mix for the user.

I tend towards letting everything be overridable, also because I don't presume I know what the user will need to override.
