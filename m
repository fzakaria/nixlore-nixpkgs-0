From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] foldersync-desktop: init at 2.8.5
Date: Sun, 15 Mar 2026 20:54:53 +0000
Message-ID: <475273.rc2937338795@nixpkgs.nixlore.dev>
In-Reply-To: <475273.patch.a8b66ca4869a@nixpkgs.nixlore.dev>
References: <475273@nixpkgs.nixlore.dev> <475273.patch.a8b66ca4869a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475273#discussion_r2937338795
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foldersync-desktop/package.nix b/pkgs/by-name/fo/foldersync-desktop/package.nix
> @@ -0,0 +1,215 @@
> [...]
> +
> +  src =
> +    let
> +      inherit (sources.${stdenv.hostPlatform.system}) arch hash;
> +      ext = if stdenv.hostPlatform.isDarwin then "zip" else "tar.gz";
> +    in
> +    fetchurl {
> +      url = "https://github.com/tacitdynamics/foldersync-desktop-production/releases/download/${version}/${pname}-${version}-${arch}.${ext}";

```suggestion
      url = "https://github.com/tacitdynamics/foldersync-desktop-production/releases/download/${version}/foldersync-desktop-${version}-${arch}.${ext}";
```
