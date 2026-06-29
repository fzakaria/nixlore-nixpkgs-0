From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildOpenSCADPackage: init
Date: Mon, 29 Jun 2026 16:56:18 +0000
Message-ID: <536489.rc3493386222@nixpkgs.nixlore.dev>
In-Reply-To: <536489.patch.5906cd4bb06d@nixpkgs.nixlore.dev>
References: <536489@nixpkgs.nixlore.dev> <536489.patch.5906cd4bb06d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536489#discussion_r3493386222
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openscad/wrapper.nix b/pkgs/by-name/op/openscad/wrapper.nix
> @@ -0,0 +1,46 @@
> [...]
> +  openscad,
> +  openscadPackages,
> +}:
> +
> +f:
> +
> +assert lib.assertMsg (builtins.isFunction f)
> +  "openscad.withPackages: Expected a function (e.g., 'ps: [ ps.bosl2 ]'), but received a ${builtins.typeOf f}.";

We avoid refencing `builtins` if the function is available in `lib`.

```suggestion
  "openscad.withPackages: Expected a function (e.g., 'ps: [ ps.bosl2 ]'), but received a ${lib.typeOf f}.";
```
