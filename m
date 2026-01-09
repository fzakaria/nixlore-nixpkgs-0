From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smartmontools: update drivedb; move to github; support auto updates
Date: Fri, 09 Jan 2026 13:18:27 +0000
Message-ID: <478194.rc2676170533@nixpkgs.nixlore.dev>
In-Reply-To: <478194.patch.c85a3f220582@nixpkgs.nixlore.dev>
References: <478194@nixpkgs.nixlore.dev> <478194.patch.c85a3f220582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478194#discussion_r2676170533
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smartmontools/package.nix b/pkgs/by-name/sm/smartmontools/package.nix
> @@ -54,6 +54,35 @@ stdenv.mkDerivation rec {
> [...]
> +  };
> +
> +  passthru.updateScript = writeShellScript "update-smartmontools" ''
> +    # Update smartmontools
> +    ${lib.getExe nix-update} --version-regex 'RELEASE_(\d+)_(\d+)(?:_(\d+))?'
> +
> +    # Update drivedb.h
> +    ${lib.getExe nix-update} "''${UPDATE_NIX_ATTR_PATH}.drivedb" --version=branch=origin/RELEASE_${

Don't need `{}` here, as bash knows `.` isn't part of the variable name.

```suggestion
    ${lib.getExe nix-update} "$UPDATE_NIX_ATTR_PATH.drivedb" --version=branch=origin/RELEASE_${
```
