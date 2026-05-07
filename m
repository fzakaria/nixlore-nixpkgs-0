From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vscode-utils.buildVscode{,Marketplace}Extension: add drv arg `defaultConfig` for setting the default value of a extension config to a package's `meta.mainProgram` or arbitary value
Date: Thu, 07 May 2026 10:34:01 +0000
Message-ID: <514753.rc3200755808@nixpkgs.nixlore.dev>
In-Reply-To: <514753.rc3198288635@nixpkgs.nixlore.dev>
References: <514753@nixpkgs.nixlore.dev> <514753.rc3198288635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514753#discussion_r3200755808
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/vscode-utils.nix b/pkgs/applications/editors/vscode/extensions/vscode-utils.nix

> Do we fail if the expression does not match? or is that not feasible here?

We have `jq -e` in https://github.com/NixOS/nixpkgs/pull/514753/changes#diff-3526af3713d68bcda1aa40515499a28900f0fa1a9064370de66a9c7743226cd5R111, from `man jq`:
> -   `--exit-status` / `-e`:
> 
> Sets the exit status of jq to 0 if the last output value was neither `false` nor `null`, 1 if the last output value was either `false` or `null`, or 4 if no valid result was ever produced. Normally jq exits with 2 if there was any usage problem or system error, 3 if there was a jq program compile error, or 0 if the jq program ran.
> 
> Another way to set the exit status is with the `halt_error` builtin function.

and `postInstall` phase of stdenv has `set -e`: https://github.com/NixOS/nixpkgs/blob/85a3681a8449b137b6f9e459fcaca81fbb15914f/pkgs/stdenv/generic/setup.sh#L4
