From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] darwin: migrate source releases from `apple-sdk` to `darwin`
Date: Sat, 11 Apr 2026 15:24:06 +0000
Message-ID: <508474.rc3068207022@nixpkgs.nixlore.dev>
In-Reply-To: <508474.patch.b00e2f3bc505@nixpkgs.nixlore.dev>
References: <508474@nixpkgs.nixlore.dev> <508474.patch.b00e2f3bc505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508474#discussion_r3068207022
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/sourceRelease/update-source-releases.sh b/pkgs/os-specific/darwin/sourceRelease/update-source-releases.sh
> @@ -23,19 +23,77 @@ trap 'rm -rf -- "$workdir"' EXIT
> [...]
> -)
> -
> -readarray -t packages < <(
> -    for file in "$pkgdir"/*; do
> -        pkg=$(basename "$file" ".nix")
> -        test ! "${ignoredPackages[$pkg]-}" && echo "$pkg"
> -    done
> +declare -a packages=(

Couldn’t we just get these from the `distribution-macOS` subdirectories? I guess not, because we only want a subset? (But e.g. do we actually want `IOFireWireFamily` any more than `vim`?)

Actually, related to my point about the source release function, couldn’t we just have `darwin.source-releases` be:

```nix
fetchFromGitHub {
  owner = "apple-oss-distributions";
  repo = "distribution-macOS";
  tag = "macos-…";
  fetchSubmodules = true;
  gitConfigFile = builtins.toFile "gitconfig-darwin-source-releases" (lib.generators.toGitINI {
    include.path = if config.gitConfigFile != null then config.gitConfigFile else "/dev/null";
    submodule.active = [
      "AvailabilityVersions"
      "CarbonHeaders"
      "CommonCrypto"
      # …
    ];
  });
  hash = "…";
}
```

which could be updated by `nix-update` in the usual way, and include all the relevant files? Then derivations can just do `src = "${source-releases}/file_cmds";`. This would cause rebuilds, though, but it seems like the most straightforward way to get what we want.
