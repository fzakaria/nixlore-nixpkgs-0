From: "LouisJalouzot" <LouisJalouzot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] foldersync-desktop: init at 2.8.5
Date: Tue, 20 Jan 2026 22:41:27 +0000
Message-ID: <475273.rc2710328558@nixpkgs.nixlore.dev>
In-Reply-To: <475273.rc2710237810@nixpkgs.nixlore.dev>
References: <475273@nixpkgs.nixlore.dev> <475273.rc2710237810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475273#discussion_r2710328558
X-GitHub-Login: LouisJalouzot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foldersync-desktop/package.nix b/pkgs/by-name/fo/foldersync-desktop/package.nix
> @@ -0,0 +1,215 @@
> [...]
> +    maintainers = with lib.maintainers; [ LouisJalouzot ];
> +    mainProgram = "foldersync-desktop";
> +    platforms = lib.attrNames sources;
> +  };
> +
> +  passthru.updateScript = ./update.sh;
> +
> +  linux = stdenv.mkDerivation {

```
  linux = stdenv.mkDerivation (finalAttrs: {
    inherit ...

    sourceRoot = "${pname}-${finalAttrs.version}";
```
I pushed this modification, what do you think?
