From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jaspr_cli: init at 0.23.0
Date: Sun, 26 Apr 2026 08:19:35 +0000
Message-ID: <491081.rc3143201527@nixpkgs.nixlore.dev>
In-Reply-To: <491081.rc3143175755@nixpkgs.nixlore.dev>
References: <491081@nixpkgs.nixlore.dev> <491081.rc3143175755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491081#discussion_r3143201527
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

> That is wrong and will not work. `updateScript` expects to get a path to an executable file, not a derivation object.

This will work if you convert to use [`writeShellScript` instead.](https://nixos.org/manual/nixpkgs/unstable/#trivial-builder-writeShellScript)

You still do your runtime Inputs like:
```nix
writeShellScript "update-jaspr_cli" ''
  PATH="${
    lib.makeBinPath [
    	common-updater-scripts
    	nix-update
    	yq-go
    	dart
    	nix
    ]
  }"
.... <your existing script>
'';
```
