From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-packages-bulk-updater: init at 0.1.0
Date: Mon, 23 Feb 2026 21:25:16 +0000
Message-ID: <493379.rc2843164034@nixpkgs.nixlore.dev>
In-Reply-To: <493379.patch.02c48cf28117@nixpkgs.nixlore.dev>
References: <493379@nixpkgs.nixlore.dev> <493379.patch.02c48cf28117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493379#discussion_r2843164034
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-packages-bulk-updater/package.nix b/pkgs/by-name/co/cosmic-packages-bulk-updater/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    mkdir $out
> +    echo '${lib.strings.concatStringsSep "\n" cosmicPackagesList}' > $out/pkgs-to-be-auto-upgraded
> +  '';
> +
> +  passthru.updateScript = writeShellScript "update-cosmic-packages" ''
> +    set -xeuf -o pipefail
> +
> +    pushd "$(${git}/bin/git rev-parse --show-toplevel)" || exit 1

```suggestion
    pushd "$(${lib.getExe git} rev-parse --show-toplevel)" || exit 1
```
