From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] vscode-extensions.leonardssh.vscord: 5.3.8 -> 5.3.9
Date: Thu, 05 Mar 2026 19:53:11 +0000
Message-ID: <471211.r3899266555@nixpkgs.nixlore.dev>
In-Reply-To: <471211@nixpkgs.nixlore.dev>
References: <471211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471211#pullrequestreview-3899266555
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> **Before merging, ensure that this backport is [acceptable for the release](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases).**

At the moment, [the “Changes acceptable for releases” section of `CONTRIBUTING.md` says:](https://github.com/NixOS/nixpkgs/blob/917fec990948658ef1ccd07cef2a1ef060786846/CONTRIBUTING.md#changes-acceptable-for-releases)

> The release branches should generally only receive backwards-compatible changes, both for the Nix expressions and derivations.
> Here are some examples of changes that are okay to backport:
> - ✔️ New packages, modules and functions
> - ✔️ Security fixes
> - ✔️ Package version updates
>   - ✔️ Patch versions with fixes
>   - ✔️ Minor versions with new functionality, but no breaking changes

I looked at [the list of commits that are in version 5.3.9 of VSCord but not in version 5.3.8](https://github.com/narcisbugeag/vscord/compare/v5.3.8...v5.3.9). It looks like most of the changes in version 5.3.9 are non-breaking internal changes. The main change seems to be that the plugin is now called “Discord Rich Presence” instead of “VSCord”. I didn’t see any breaking changes so I would say that this pull request is acceptable for release.

Additionally, I tested out this pull request by doing the following:

1. Create a file named `vscord-test.nix` that contains the following Nix expression:

    ```nix
    # This file is dedicated to the public domain using 🅭🄍1.0:
    # <https://creativecommons.org/publicdomain/zero/1.0>.
    let
      nixpkgsCommit = "ac85827229b0e48291b7857f1d230f8dc87e1793";
      nixpkgsDirectory = builtins.fetchTarball {
        url = "https://github.com/NixOS/nixpkgs/archive/${nixpkgsCommit}.tar.gz";
        sha256 = "0g69sicxl7bladh0ss1903g39dkw0y2k530ishpqs4fdf4vaqdax";
      };
      pkgs = import nixpkgsDirectory {
        config.allowUnfree = true;
      };
      customVSCodium = pkgs.vscode-with-extensions.override {
        vscode = pkgs.vscodium;
        vscodeExtensions = [
          pkgs.vscode-extensions.leonardssh.vscord
        ];
      };
    in
    pkgs.mkShellNoCC {
      name = "shell-for-testing-vscord";
      packages = [
        pkgs.discord
        customVSCodium
      ];
      shellHook = ''
        discord &
        codium &
        wait
        exit
      '';
    }
    ```
1. Start Discord and VSCodium by running this command:

    ```bash
    nix-shell <path to vscord-test.nix>
    ```
1. After Discord finishes starting, log in to Discord if needed.

1. Once Discord finishes loading, switch to the VSCodium window.

1. In VSCodium, there will be an error notification that says that “Discord Rich Presence” could not connect to Discord Gateway. Click the “Reconnect” button on that notification.

1. Click on your profile picture in the bottom left corner of the Discord app. It should say that you are currently playing “Code”.

1. After you’re done, quit Discord and close out of VSCodium.

I was able to verify that the new version of VSCord works properly by following those steps.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 471211`
Commit: `ac85827229b0e48291b7857f1d230f8dc87e1793`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.leonardssh.vscord

Reviewed-by: Jayman2000 <Jayman2000@users.noreply.github.com>
