From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildOpenSCADPackage: init
Date: Mon, 29 Jun 2026 16:56:57 +0000
Message-ID: <536489.rc3493390618@nixpkgs.nixlore.dev>
In-Reply-To: <536489.patch.5906cd4bb06d@nixpkgs.nixlore.dev>
References: <536489@nixpkgs.nixlore.dev> <536489.patch.5906cd4bb06d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536489#discussion_r3493390618
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openscad/wrapper.nix b/pkgs/by-name/op/openscad/wrapper.nix
> @@ -0,0 +1,46 @@
> [...]
> +  "openscad.withPackages: Expected a function (e.g., 'ps: [ ps.bosl2 ]'), but received a ${builtins.typeOf f}.";
> +
> +let
> +  selectedPackages = f openscadPackages;
> +
> +  validOutputs = map (p: p.outPath or "") (builtins.attrValues openscadPackages);
> +
> +  invalidPackages = builtins.filter (

```suggestion
  invalidPackages = lib.filter (
```
