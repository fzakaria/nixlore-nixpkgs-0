From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildOpenSCADPackage: init
Date: Thu, 02 Jul 2026 17:21:52 +0000
Message-ID: <536489.rc3514953986@nixpkgs.nixlore.dev>
In-Reply-To: <536489.patch.5906cd4bb06d@nixpkgs.nixlore.dev>
References: <536489@nixpkgs.nixlore.dev> <536489.patch.5906cd4bb06d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536489#discussion_r3514953986
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openscad/wrapper.nix b/pkgs/by-name/op/openscad/wrapper.nix
> @@ -9,15 +9,15 @@
>  
>  f:
>  
> -assert lib.assertMsg (builtins.isFunction f)
> -  "openscad.withPackages: Expected a function (e.g., 'ps: [ ps.bosl2 ]'), but received a ${builtins.typeOf f}.";
> +assert lib.assertMsg (lib.isFunction f || (lib.isAttrs f && f ? __functor))

`lib.isFunction` treats a callable-set as a function.
