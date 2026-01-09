From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smartmontools: update drivedb; move to github; support auto updates
Date: Fri, 09 Jan 2026 19:27:19 +0000
Message-ID: <478194.rc2677376223@nixpkgs.nixlore.dev>
In-Reply-To: <478194.patch.c85a3f220582@nixpkgs.nixlore.dev>
References: <478194@nixpkgs.nixlore.dev> <478194.patch.c85a3f220582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478194#discussion_r2677376223
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smartmontools/package.nix b/pkgs/by-name/sm/smartmontools/package.nix
> @@ -54,6 +54,39 @@ stdenv.mkDerivation rec {
> [...]
> +          # Necessary so that nix-update can update the drivedb
> +          inherit src;
> +          pname = "smartmontools-drivedb";
> +          version = "${finalAttrs.version}-drivedb-unstable";
> +        };
> +      };
> +    in
> +    src;

Testing locally, the update script doesn't need a `src` let binding, it only needs `passthru.src`.


```suggestion
  drivedb = fetchFromGitHub {
    owner = "smartmontools";
    repo = "smartmontools";
    rev = "794fa5069ee298c82f93ff0a7f7ef6a5fdd10e5e";
    hash = "sha256-WBed5elI+WsIiIJ1YVkdVGJ4XMrGRFIFWqk6ffVl0bU=";
    # downloadToTemp doesn't work for fetchFromGitHub,
    # so we move things out of $out, remove $out, move them back
    postFetch = ''
      mv "$out/smartmontools/drivedb.h" "$TMPDIR/drivedb.h"
      rm -rf "$out"
      mv "$TMPDIR/drivedb.h" "$out"
    '';
    passthru = {
      # Necessary so that nix-update can update the drivedb
      src = finalAttrs.drivedb;
      pname = "smartmontools-drivedb";
      version = "${finalAttrs.version}-drivedb-unstable";
    };
  };
```
