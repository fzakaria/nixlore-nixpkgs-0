From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] charles5: 5.0 -> 5.0.3
Date: Wed, 07 Jan 2026 04:53:11 +0000
Message-ID: <477629.rc2667062140@nixpkgs.nixlore.dev>
In-Reply-To: <477629.patch.8338660aa7c0@nixpkgs.nixlore.dev>
References: <477629@nixpkgs.nixlore.dev> <477629.patch.8338660aa7c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477629#discussion_r2667062140
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/charles/default.nix b/pkgs/applications/networking/charles/default.nix
> @@ -88,16 +93,27 @@ let
> [...]
> +        #!nix-shell -i bash -p curl gnugrep common-updater-scripts
> +
> +        set -eu -o pipefail
> +
> +        version=$(curl -s https://www.charlesproxy.com/download/ | grep -oP 'Version \K[0-9.]+' | head -n1)
> +
> +        update-source-version charles5 "$version"
> +      '';

The updateScript implementation could be more robust. Consider using lib.makeBinPath to construct the PATH variable instead of relying on nix-shell's -p flag. This pattern is used in other packages like Firefox and provides better reliability. For example, the script could be structured as:

```nix
writeScript "update-charles" ''
  #!${runtimeShell}
  PATH=${lib.makeBinPath [common-updater-scripts curl gnugrep]}
  
  set -eu -o pipefail
  
  version=$(curl -s https://www.charlesproxy.com/download/ | grep -oP 'Version \K[0-9.]+' | head -n1)
  
  update-source-version charles5 "$version"
''
```

This approach also requires adding `runtimeShell` to the function parameters.
