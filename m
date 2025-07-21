From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discord: Add update script which updates all variants
Date: Mon, 21 Jul 2025 10:49:32 +0000
Message-ID: <426948.c3096183621@nixpkgs.nixlore.dev>
In-Reply-To: <426948@nixpkgs.nixlore.dev>
References: <426948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426948#issuecomment-3096183621
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is still one problem with this "all updates at once" approach: This will trigger on each of the 4 attributes. This means that r-ryantm will open 4 separate PRs, each containing all of the updates.

I came up with something like this instead:
```nix
        updateScript = writeScript "discord-update-script" ''
          #!/usr/bin/env nix-shell
          #!nix-shell -i bash -p curl gnugrep common-updater-scripts
          set -euo pipefail

          # Linux
          url=$(curl -sI -o /dev/null -w '%header{location}' "https://discord.com/api/download/${branch}?platform=linux&format=tar.gz")
          version=$(echo $url | grep -oP '/\K(\d+\.){2}\d+')
          update-source-version "pkgsCross.gnu64.${pname}" "$version" \
            --file=./pkgs/applications/networking/instant-messengers/discord/default.nix --version-key=${branch}

          # Darwin
          url=$(curl -sI -o /dev/null -w '%header{location}' "https://discord.com/api/download/${branch}?platform=osx&format=dmg")
          version=$(echo $url | grep -oP '/\K(\d+\.){2}\d+')
          update-source-version "pkgsCross.aarch64-darwin.${pname}" "$version" \
            --file=./pkgs/applications/networking/instant-messengers/discord/default.nix --version-key=${branch}
        '';
```

(based on some other refactors)

This merges the two update scripts for linux and darwin into one. This already makes sure that each attribute is updated as a unit for both platforms.

I think that splitting the version + src information up in a way that will prevent merge conflicts is still the best idea. Maybe just in separate files. Then r-ryantm can open one PR per attribute, which will update both platforms together.
