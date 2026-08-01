From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proxyman: add darwin support
Date: Sat, 01 Aug 2026 12:12:24 +0000
Message-ID: <547567.rc3695579803@nixpkgs.nixlore.dev>
In-Reply-To: <547567.rc3691907157@nixpkgs.nixlore.dev>
References: <547567@nixpkgs.nixlore.dev> <547567.rc3691907157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547567#discussion_r3695579803
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proxyman/package.nix b/pkgs/by-name/pr/proxyman/package.nix
> @@ -1,63 +1,60 @@
> [...]
> -  src = appimageContents;
> -
> -  extraInstallCommands = ''
> -    install -Dm444 ${appimageContents}/proxyman.desktop -t $out/share/applications
> -    install -Dm444 ${appimageContents}/proxyman.png -t $out/share/icons/hicolor/256x256/apps
> -    substituteInPlace $out/share/applications/proxyman.desktop \
> -      --replace-fail "Exec=AppRun" "Exec=proxyman --"
> +  updateScript = writeShellScript "proxyman-update-script" ''

Good catch, I've updated the script so it now generates proper per-variant commit messages - tested with old versions `3.16.0` (linux) / `6.13.0` (darwin):

```
proxyman: (linux) 3.16.0 -> 3.16.1
proxyman: (darwin) 6.13.0 -> 6.14.0
```

Note: this works via `maintainers/scripts/update.nix`, but `nixpkgs-update` (r-ryantm) ignores it - it titles commits from evaluating `version` on its Linux host, and drops darwin-only updates entirely ("Package version did not change."). So darwin bumps land only alongside linux releases or via manual `update.nix` runs.
