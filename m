From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smartmontools: update drivedb; move to github; support auto updates
Date: Fri, 09 Jan 2026 17:58:43 +0000
Message-ID: <478194.rc2677111425@nixpkgs.nixlore.dev>
In-Reply-To: <478194.rc2676200665@nixpkgs.nixlore.dev>
References: <478194@nixpkgs.nixlore.dev> <478194.rc2676200665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478194#discussion_r2677111425
X-GitHub-Login: Samasaur1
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

Just tried replacing the drivedb derivation with
```nix
  drivedb =
    let
      src = fetchFromGitHub {
        owner = "smartmontools";
        repo = "smartmontools";
        rev = "3aa31588c238e3a68684deb72c86a3af09de0a53";
        hash = "sha256-UNOgNTLE//R5gAUcw+rJdQrG5kayYL2PKkF9DgJOmRM=";
        downloadToTemp = true;
        postFetch = ''
          cp "$downloadedFile/smartmontools/drivedb.h" "$out"
        '';
        passthru = {
          inherit src;
          pname = "smartmontools-drivedb";
        };
      };
    in
      src;
```
(both with and without `pname`) but nix-update still fails saying `Nix's builtins.parseDrvName could not parse the version from source`
