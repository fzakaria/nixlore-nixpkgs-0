From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] concourse: init at 7.14.2
Date: Thu, 23 Oct 2025 19:33:56 +0000
Message-ID: <440052.rc2456952977@nixpkgs.nixlore.dev>
In-Reply-To: <440052.patch.1b215da7507f@nixpkgs.nixlore.dev>
References: <440052@nixpkgs.nixlore.dev> <440052.patch.1b215da7507f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440052#discussion_r2456952977
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/concourse/update-script.nix b/pkgs/by-name/co/concourse/update-script.nix
> @@ -0,0 +1,43 @@
> [...]
> +  ${lib.getExe nix-update} "$UPDATE_NIX_ATTR_PATH"
> +
> +  # Update elm deps
> +  cp "$(nix-build -A "$UPDATE_NIX_ATTR_PATH".src)/web/elm/elm.json" elm.json
> +  trap 'rm -rf elm.json registry.dat &> /dev/null' EXIT
> +  ${lib.getExe elm2nix} convert > pkgs/by-name/co/concourse/elm-srcs.nix
> +  ${lib.getExe nixfmt} pkgs/by-name/co/concourse/elm-srcs.nix
> +  ${lib.getExe elm2nix} snapshot

```suggestion
  elm2nix convert > pkgs/by-name/co/concourse/elm-srcs.nix
  nixfmt pkgs/by-name/co/concourse/elm-srcs.nix
  elm2nix snapshot
```
