From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smartmontools: update drivedb; move to github; support auto updates
Date: Fri, 09 Jan 2026 19:29:20 +0000
Message-ID: <478194.rc2677380800@nixpkgs.nixlore.dev>
In-Reply-To: <478194.patch.c85a3f220582@nixpkgs.nixlore.dev>
References: <478194@nixpkgs.nixlore.dev> <478194.patch.c85a3f220582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478194#discussion_r2677380800
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smartmontools/package.nix b/pkgs/by-name/sm/smartmontools/package.nix
> @@ -54,6 +54,39 @@ stdenv.mkDerivation rec {
> [...]
> +          pname = "smartmontools-drivedb";
> +          version = "${finalAttrs.version}-drivedb-unstable";
> +        };
> +      };
> +    in
> +    src;
> +
> +  passthru.updateScript = writeShellScript "update-smartmontools" ''

The update script is easier to test/debug/run manually if you add:


```suggestion
  passthru.updateScript = writeShellScript "update-smartmontools" ''
    # Set a default attribute path
    UPDATE_NIX_ATTR_PATH="''${UPDATE_NIX_ATTR_PATH:-smartmontools}"

```
