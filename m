From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildOpenSCADPackage: init
Date: Mon, 29 Jun 2026 13:10:59 +0000
Message-ID: <536489.rc3491931530@nixpkgs.nixlore.dev>
In-Reply-To: <536489.patch.5906cd4bb06d@nixpkgs.nixlore.dev>
References: <536489@nixpkgs.nixlore.dev> <536489.patch.5906cd4bb06d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536489#discussion_r3491931530
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openscad/wrapper.nix b/pkgs/by-name/op/openscad/wrapper.nix
> @@ -0,0 +1,39 @@
> [...]
> +  openscadPackages,
> +}:
> +
> +# f can be a list of packages or a function returning a list of packages (e.g. ps: [ ps.bosl2 ])
> +f:
> +
> +let
> +  selectedPackages = if lib.isFunction f then f openscadPackages else f;

This can be simplified as

```suggestion
  selectedPackages = if lib.toFunction f openscadPackages;
```

This reminds me that `python3.withPackages` now explicitly warn against something like `python3.withPackages (ps: [ python3Packages.requests ])`, expecting developers to write `python3.withPackages (ps: with ps; [ requests ])` instead.

I'm not sure if it is a good design choice to additionally allow `openscad.withPackages` to accept a list.
It wouldn't be a problem as the `python3Packages` since most packages in `openscadPackages` don't even depend on `openscad`.
As you are the one who are going to maintain them, it's up to you to make the design choice.
