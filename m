From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binaryen: add updateScript
Date: Wed, 05 Aug 2026 00:36:35 +0000
Message-ID: <547378.rc3717128428@nixpkgs.nixlore.dev>
In-Reply-To: <547378.r4860048035@nixpkgs.nixlore.dev>
References: <547378@nixpkgs.nixlore.dev> <547378.r4860048035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547378#discussion_r3717128428
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/binaryen/update.sh b/pkgs/development/compilers/binaryen/update.sh
> @@ -0,0 +1,25 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p common-updater-scripts curl jq nix nix-update
> +
> +set -euo pipefail
> +
> +curl_github() {

can we inline this into the derivation? something like

```
  # add to the function args:
  writeShellApplication,
  common-updater-scripts,
  curl,
  jq,
  nix,
  nix-update,

  passthru = {
    tests = { inherit emscripten; };
    inherit testsuite; # For updateScript to use.
    updateScript = lib.getExe (writeShellApplication {
      name = "binaryen-update";
      runtimeInputs = [
        common-updater-scripts
        curl
        jq
        nix
        nix-update
      ];
      text = ''
        nix-update binaryen

        # keep the testsuite pin on binaryen's submodule pointer at the new tag
        tag=$(nix eval --raw --file . binaryen.src.rev)
        rev=$(curl -fsSL "https://api.github.com/repos/WebAssembly/binaryen/contents/test/spec/testsuite?ref=$tag" | jq -er .sha)
        if [[ $rev != "$(nix eval --raw --file . binaryen.testsuite.rev)" ]]; then
          update-source-version binaryen --source-key=testsuite --rev="$rev" --ignore-same-version
        fi
      '';
    });
  };
```

I'm not sure where $rev is coming from in line 23 -- I got an unbound variable trying to test it there.
Inlining makes the script closer to six lines, and it stays in the derivation. Do we also need this github token? We're only checking the version once, so I assume we're not getting too rate limited.
