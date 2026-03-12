From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] updateAutotoolsGnuConfigScriptsHook: fix error: attribute 'shell'
Date: Thu, 12 Mar 2026 08:16:33 +0000
Message-ID: <497701.r3934713425@nixpkgs.nixlore.dev>
In-Reply-To: <497701@nixpkgs.nixlore.dev>
References: <497701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497701#pullrequestreview-3934713425
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
$ nix-build -A pkgsCross.aarch64-multiplatform.updateAutotoolsGnuConfigScriptsHook
/nix/store/zs309khgy4bdpn8mw72ik9sz1brnsalx-update-autotools-gnu-config-scripts-hook

$ cat /nix/store/zs309khgy4bdpn8mw72ik9sz1brnsalx-update-autotools-gnu-config-scripts-hook/nix-support/setup-hook
appendToVar preConfigurePhases updateAutotoolsGnuConfigScriptsPhase

updateAutotoolsGnuConfigScriptsPhase() {
    if [ -n "${dontUpdateAutotoolsGnuConfigScripts-}" ]; then return; fi

    for script in config.sub config.guess; do
        for f in $(find . -type f -name "$script"); do
            echo "Updating Autotools / GNU config script to a newer upstream version: $f"
            cp -f "/nix/store/gxk47n4fw3ymasq76s5mf9gdzd60g3ns-gnu-config-aarch64-unknown-linux-gnu-2024-01-01/$script" "$f"
        done
    done
}

$ file /nix/store/gxk47n4fw3ymasq76s5mf9gdzd60g3ns-gnu-config-aarch64-unknown-linux-gnu-2024-01-01/config.guess
/nix/store/gxk47n4fw3ymasq76s5mf9gdzd60g3ns-gnu-config-aarch64-unknown-linux-gnu-2024-01-01/config.guess: a /nix/store/2hjsch59amjs3nbgh7ahcfzm2bfwl8zi-bash-5.3p9/bin/bash script, ASCII text executable
```

the resulting derivation does run on aarch64-multiplatform, but it produces output for a x86_64 machine!

but that's not what we asked for:
```
$ nix-instantiate --eval -A 'pkgsCross.aarch64-multiplatform.updateAutotoolsGnuConfigScriptsHook.stdenv.hostPlatform.system'
"aarch64-linux"
$ nix-instantiate --eval -A 'pkgsCross.aarch64-multiplatform.updateAutotoolsGnuConfigScriptsHook.stdenv.targetPlatform.system'
"aarch64-linux"
```

we asked nix for a derivation whose output can be run on aarch64-linux (that part's right), and that this output should itself produce results suitable for aarch64-linux (the derivation did not uphold that).
