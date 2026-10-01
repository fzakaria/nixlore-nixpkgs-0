From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_ejabberd:_26.07_=E2=86=92_26.09?=
Date: Thu, 01 Oct 2026 15:30:31 +0000
Message-ID: <568271.rc4157265556@nixpkgs.nixlore.dev>
In-Reply-To: <568271.patch.3a278bac9e7a@nixpkgs.nixlore.dev>
References: <568271@nixpkgs.nixlore.dev> <568271.patch.3a278bac9e7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568271#discussion_r4157265556
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ej/ejabberd/update.sh b/pkgs/by-name/ej/ejabberd/update.sh
> @@ -1,5 +1,5 @@
>  #!/usr/bin/env nix-shell
> -#!nix-shell -I nixpkgs=./. -i bash -p curl jq common-updater-scripts "rebar3WithPlugins {globalPlugins = [beamPackages.rebar3-nix];}" erlang autoconf automake nixfmt
> +#!nix-shell -I nixpkgs=./. -i bash -p curl jq common-updater-scripts "rebar3WithPlugins {globalPlugins = [beamPackages.rebar3-nix];}" beamPackages.erlang autoconf automake nixfmt

```suggestion
#!nix-shell -I nixpkgs=./. -i bash -p curl jq common-updater-scripts "beamMinimalPackages.rebar3WithPlugins {globalPlugins = [beamMinimalPackages.rebar3-nix];}" beamMinimalPackages.erlang autoconf automake nixfmt
```

nit: this can save hundreds of megabytes by avoiding the gui deps.
