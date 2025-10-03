From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/syncthing: add guiPasswordFile option, add and move Syncthing tests
Date: Fri, 03 Oct 2025 10:22:17 +0000
Message-ID: <446197.rc2401463965@nixpkgs.nixlore.dev>
In-Reply-To: <446197.patch.dffad9dff3a7@nixpkgs.nixlore.dev>
References: <446197@nixpkgs.nixlore.dev> <446197.patch.dffad9dff3a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446197#discussion_r2401463965
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -1404,12 +1404,12 @@ in
> [...]
> -  syncthing-no-settings = runTest ./syncthing-no-settings.nix;
> -  syncthing-relay = runTest ./syncthing-relay.nix;
> +  syncthing = runTest ./syncthing/syncthing.nix;
> +  syncthing-folders = runTest ./syncthing/syncthing-folders.nix;
> +  syncthing-init = runTest ./syncthing/syncthing-init.nix;
> +  syncthing-many-devices = runTest ./syncthing/syncthing-many-devices.nix;
> +  syncthing-no-settings = runTest ./syncthing/syncthing-no-settings.nix;
> +  syncthing-relay = runTest ./syncthing/syncthing-relay.nix;

```suggestion
  syncthing = runTest ./syncthing/main.nix;
  syncthing-folders = runTest ./syncthing/folders.nix;
  syncthing-init = runTest ./syncthing/init.nix;
  syncthing-many-devices = runTest ./syncthing/many-devices.nix;
  syncthing-no-settings = runTest ./syncthing/no-settings.nix;
  syncthing-relay = runTest ./syncthing/relay.nix
```
