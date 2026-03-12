From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] updateAutotoolsGnuConfigScriptsHook: fix error: attribute 'shell'
Date: Thu, 12 Mar 2026 12:22:50 +0000
Message-ID: <497701.rc2924264551@nixpkgs.nixlore.dev>
In-Reply-To: <497701.rc2924116947@nixpkgs.nixlore.dev>
References: <497701@nixpkgs.nixlore.dev> <497701.rc2924116947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497701#discussion_r2924264551
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -288,7 +288,7 @@ with pkgs;
>      name = "update-autotools-gnu-config-scripts-hook";
>      substitutions = {
>        gnu_config = gnu-config.override {
> -        runtimeShell = targetPackages.stdenv.shell;
> +        runtimeShell = targetPackages.stdenv.shell or targetPackages.stdenv.cc.shell;

Yes this works as well.
```bash
[root@jonquille:/persistent/nixpkgs]# nix-build -A pkgsCross.aarch64-multiplatform.updateAutotoolsGnuConfigScriptsHook
/nix/store/83qlkljh504aabkickvkbj8jlqk04qm8-update-autotools-gnu-config-scripts-hook

[root@jonquille:/persistent/nixpkgs]# cat /nix/store/83qlkljh504aabkickvkbj8jlqk04qm8-update-autotools-gnu-config-scripts-hook/nix-support/setup-hook
appendToVar preConfigurePhases updateAutotoolsGnuConfigScriptsPhase

updateAutotoolsGnuConfigScriptsPhase() {
    if [ -n "${dontUpdateAutotoolsGnuConfigScripts-}" ]; then return; fi

    for script in config.sub config.guess; do
        for f in $(find . -type f -name "$script"); do
            echo "Updating Autotools / GNU config script to a newer upstream version: $f"
            cp -f "/nix/store/p45jswbyar3viz4lczvhb23zfgv99anx-gnu-config-aarch64-unknown-linux-gnu-2024-01-01/$script" "$f"
        done
    done
}

[root@jonquille:/persistent/nixpkgs]# file /nix/store/p45jswbyar3viz4lczvhb23zfgv99anx-gnu-config-aarch64-unknown-linux-gnu-2024-01-01/config.*
/nix/store/p45jswbyar3viz4lczvhb23zfgv99anx-gnu-config-aarch64-unknown-linux-gnu-2024-01-01/config.guess: a /nix/store/qjrfpxq62kdvbswwdm0ifrcy02vi42cq-bash-aarch64-unknown-linux-gnu-5.3p9/bin/bash script, ASCII text executable
/nix/store/p45jswbyar3viz4lczvhb23zfgv99anx-gnu-config-aarch64-unknown-linux-gnu-2024-01-01/config.sub:   a /nix/store/qjrfpxq62kdvbswwdm0ifrcy02vi42cq-bash-aarch64-unknown-linux-gnu-5.3p9/bin/bash script, ASCII text executable

[root@jonquille:/persistent/nixpkgs]# nix-instantiate --eval -A 'pkgsCross.aarch64-multiplatform.updateAutotoolsGnuConfigScriptsHook.stdenv.hostPlatform.system'
"aarch64-linux"

[root@jonquille:/persistent/nixpkgs]# nix-instantiate --eval -A 'pkgsCross.aarch64-multiplatform.updateAutotoolsGnuConfigScriptsHook.stdenv.targetPlatform.system'
"aarch64-linux"

[root@jonquille:/persistent/nixpkgs]# nix-build -A updateAutotoolsGnuConfigScriptsHook
/nix/store/w3376mxqjliq5nvhajhl7g47a87fdb6k-update-autotools-gnu-config-scripts-hook

[root@jonquille:/persistent/nixpkgs]# cat /nix/store/w3376mxqjliq5nvhajhl7g47a87fdb6k-update-autotools-gnu-config-scripts-hook//nix-support/setup-hook
appendToVar preConfigurePhases updateAutotoolsGnuConfigScriptsPhase

updateAutotoolsGnuConfigScriptsPhase() {
    if [ -n "${dontUpdateAutotoolsGnuConfigScripts-}" ]; then return; fi

    for script in config.sub config.guess; do
        for f in $(find . -type f -name "$script"); do
            echo "Updating Autotools / GNU config script to a newer upstream version: $f"
            cp -f "/nix/store/169klxqlm38654gn6vwj8ha664fhskkg-gnu-config-2024-01-01/$script" "$f"
        done
    done
}

[root@jonquille:/persistent/nixpkgs]# file /nix/store/169klxqlm38654gn6vwj8ha664fhskkg-gnu-config-2024-01-01/config.*
/nix/store/169klxqlm38654gn6vwj8ha664fhskkg-gnu-config-2024-01-01/config.guess: a /nix/store/2hjsch59amjs3nbgh7ahcfzm2bfwl8zi-bash-5.3p9/bin/bash script, ASCII text executable
/nix/store/169klxqlm38654gn6vwj8ha664fhskkg-gnu-config-2024-01-01/config.sub:   a /nix/store/2hjsch59amjs3nbgh7ahcfzm2bfwl8zi-bash-5.3p9/bin/bash script, ASCII text executable

[root@jonquille:/persistent/nixpkgs]# nix-instantiate --eval -A 'updateAutotoolsGnuConfigScriptsHook.stdenv.hostPlatform.system'
"x86_64-linux"

[root@jonquille:/persistent/nixpkgs]# nix-instantiate --eval -A 'updateAutotoolsGnuConfigScriptsHook.stdenv.targetPlatform.system'
"x86_64-linux"
```
