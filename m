From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jaspr_cli: init at 0.23.0
Date: Sun, 26 Apr 2026 07:54:47 +0000
Message-ID: <491081.rc3143175755@nixpkgs.nixlore.dev>
In-Reply-To: <491081.patch.a120c9144abc@nixpkgs.nixlore.dev>
References: <491081@nixpkgs.nixlore.dev> <491081.patch.a120c9144abc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491081#discussion_r3143175755
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jaspr_cli/package.nix b/pkgs/by-name/ja/jaspr_cli/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +  # Workspace dependencies break the Nix build which expects
> +  # all dependencies to be resolved via the lockfile.
> +  preBuild = ''
> +    yq -i 'del(.resolution)' pubspec.yaml
> +  '';
> +
> +  passthru = {
> +    updateScript = lib.getExe (callPackage ./update.nix { });

IMO There is no need to use `lib.getExe` in an updateScript with the use of `writeShellScript` instead in the `update.nix` file.

```suggestion
    updateScript = callPackage ./update.nix { };
```

There is good example of this being not needed is the tor package: https://github.com/NixOS/nixpkgs/blob/b839da9c5fc3474bc999c90ce07c1b25495d9e1b/pkgs/by-name/to/tor/package.nix#L123
