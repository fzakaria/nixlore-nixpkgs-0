From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smartmontools: update drivedb; move to github; support auto updates
Date: Fri, 09 Jan 2026 13:28:33 +0000
Message-ID: <478194.rc2676200665@nixpkgs.nixlore.dev>
In-Reply-To: <478194.patch.c85a3f220582@nixpkgs.nixlore.dev>
References: <478194@nixpkgs.nixlore.dev> <478194.patch.c85a3f220582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478194#discussion_r2676200665
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smartmontools/package.nix b/pkgs/by-name/sm/smartmontools/package.nix
> @@ -54,6 +54,35 @@ stdenv.mkDerivation rec {
> [...]
> +        rm $out/smartmontools/drivedb.h.raw.asc
> +      '';
> +    };
> +
> +    installPhase = ''
> +      cp $src/smartmontools/drivedb.h $out
> +    '';
> +  };

I don't think this needs to be two derivations. The initial FOD can install `drivedb.h` to `$out` in its `postFetch`. This'll be easier if you also use `downloadToTemp`, so you don't need to do a `rm $out` dance:

```nix
downloadToTemp = true;  
postFetch = ''  
  cp "$downloadedFile/smartmontools/drivedb.h" "$out"
'';
```

If you want to pass in extra attrs (like `pname`, `version`, etc), some may be supported by `fetchFromGitHub`, others may need passing via `derivationArgs`.
