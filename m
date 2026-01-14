From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] foldersync-desktop: init at 2.8.5
Date: Wed, 14 Jan 2026 23:51:20 +0000
Message-ID: <475273.rc2692471052@nixpkgs.nixlore.dev>
In-Reply-To: <475273.patch.a8b66ca4869a@nixpkgs.nixlore.dev>
References: <475273@nixpkgs.nixlore.dev> <475273.patch.a8b66ca4869a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475273#discussion_r2692471052
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foldersync-desktop/package.nix b/pkgs/by-name/fo/foldersync-desktop/package.nix
> @@ -0,0 +1,206 @@
> [...]
> +  };
> +
> +  src = fetchurl (
> +    sources.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}")
> +  );
> +
> +  linux = stdenv.mkDerivation {
> +    inherit pname version src;

```suggestion
  linux = stdenv.mkDerivation (finalAttrs: {
    pname = "foldersync-desktop";
    version = "2.8.3";
    
    src =
      let
        inherit (finalAttrs) version;
        inherit (sources.${stdenv.hostPlatform}) arch hash;
      in
      fetchurl {
      url = "https://github.com/tacitdynamics/foldersync-desktop-production/releases/download/${version}/foldersync-desktop-${version}-${arch}.tar.gz";
      inherit hash;
    };
```
