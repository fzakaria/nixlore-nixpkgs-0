From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plover: provide `wrapPloverExes` and `withPlugins`
Date: Wed, 05 Aug 2026 22:25:06 +0000
Message-ID: <518828.rc3724500173@nixpkgs.nixlore.dev>
In-Reply-To: <518828.patch.a970e74ca3d4@nixpkgs.nixlore.dev>
References: <518828@nixpkgs.nixlore.dev> <518828.patch.a970e74ca3d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518828#discussion_r3724500173
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plover/wrap-plover-exes.nix b/pkgs/development/python-modules/plover/wrap-plover-exes.nix
> @@ -0,0 +1,42 @@
> [...]
> +python-env:
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "plover-wrapper-with-plugins";
> +  inherit (plover) version;
> +  nativeBuildInputs = [
> +    makeWrapper
> +  ];
> +  dontUnpack = true;

```suggestion
  dontUnpack = true;
  dontConfigure = true;
  dontBuild = true;
```
