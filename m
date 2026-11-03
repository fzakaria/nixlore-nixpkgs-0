From: "DmitrySkibitsky" <DmitrySkibitsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotifast: 0.14.2 -> 0.17.1
Date: Tue, 03 Nov 2026 09:35:36 +0000
Message-ID: <581691.rc4452948808@nixpkgs.nixlore.dev>
In-Reply-To: <581691.rc4452842789@nixpkgs.nixlore.dev>
References: <581691@nixpkgs.nixlore.dev> <581691.rc4452842789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581691#discussion_r4452948808
X-GitHub-Login: DmitrySkibitsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotifast/package.nix b/pkgs/by-name/sp/spotifast/package.nix
> @@ -77,6 +77,11 @@ rustPlatform.buildRustPackage rec {
>  
>    nativeCheckInputs = lib.optionals stdenv.hostPlatform.isLinux [ dbus ];
>  
> +  # Orphan soloist process never appears in the Nix sandbox; upstream CI runs it outside Nix. (https://github.com/crmne/spotifast/commit/fdbb61230b78648b76ff53611b80d882caea8d73)
> +  cargoTestFlags = [
> +    "--skip=soloist::tests::reclaims_a_leftover_soloist_from_this_installation"

confirmed on an real build of app
```bash
unpacking 'github:NixOS/nixpkgs/0d0640e54398b064d01edf4e2b9640e80ccbe3a5' into the Git cache...
these 13 derivations will be built:
  /nix/store/s3bkpvjkcjs8h1895a23bw6w8payi0fm-builder.pl.drv
...
spotifast>    Compiling fastframe-emoji v0.15.4 (https://github.com/crmne/fastframe?tag=v0.15.4#8faf6f99)
spotifast>    Compiling fastframe-text v0.15.4 (https://github.com/crmne/fastframe?tag=v0.15.4#8faf6f99)
spotifast>    Compiling fastframe-scroll v0.15.4 (https://github.com/crmne/fastframe?tag=v0.15.4#8faf6f99)
spotifast>    Compiling fastframe-theme v0.15.4 (https://github.com/crmne/fastframe?tag=v0.15.4#8faf6f99)
spotifast>    Compiling fastframe-instance v0.15.4 (https://github.com/crmne/fastframe?tag=v0.15.4#8faf6f99)
spotifast>    Compiling md-5 v0.10.6
spotifast>    Compiling urlencoding v2.1.3
spotifast>    Compiling fastframe-shell v0.15.4 (https://github.com/crmne/fastframe?tag=v0.15.4#8faf6f99)
spotifast>    Compiling fastframe-titlebar v0.15.4 (https://github.com/crmne/fastframe?tag=v0.15.4#8faf6f99)
spotifast>    Compiling fastframe-graphics v0.15.4 (https://github.com/crmne/fastframe?tag=v0.15.4#8faf6f99)
spotifast>    Compiling librespot-playback v0.8.0 (https://github.com/crmne/librespot?rev=3ba977f1f918582edce566cfc16617f8eccdfb1e#3ba977f1)
spotifast>    Compiling librespot-connect v0.8.0 (https://github.com/crmne/librespot?rev=3ba977f1f918582edce566cfc16617f8eccdfb1e#3ba977f1)
spotifast>     Finished `release` profile [optimized] target(s) in 4m 55s
spotifast> Executing cargoInstallPostBuildHook
spotifast> Finished cargoInstallPostBuildHook
spotifast> Finished cargoBuildHook
spotifast> buildPhase completed in 4 minutes 56 seconds
spotifast> Running phase: checkPhase
spotifast> Executing cargoCheckHook
spotifast> cargoCheckHook flags: -j 24 --profile release --target x86_64-unknown-linux-gnu --offline --skip=soloist::tests::reclaims_a_leftover_soloist_from_this_installation --
spotifast> error: unexpected argument '--skip' found
spotifast> 
spotifast>   tip: to pass '--skip' as a value, use '-- --skip'
spotifast> 
spotifast> Usage: cargo test --jobs <N> --profile <PROFILE-NAME> --target [<TRIPLE>] --offline [TESTNAME] [-- [ARGS]...]
spotifast> 
spotifast> For more information, try '--help'.
error: Cannot build '/nix/store/2bv030aci0xm8lssnqn6lmqk00miyrvx-spotifast-0.16.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/2ibv238s9f87xlaafk5v0wkxhsadbkd4-spotifast-0.16.0
       Last 25 log lines:
       >    Compiling fastframe-scroll v0.15.4 (https://github.com/crmne/fastframe?tag=v0.15.4#8faf6f99)
       >    Compiling fastframe-theme v0.15.4 (https://github.com/crmne/fastframe?tag=v0.15.4#8faf6f99)
       >    Compiling fastframe-instance v0.15.4 (https://github.com/crmne/fastframe?tag=v0.15.4#8faf6f99)
       >    Compiling md-5 v0.10.6
       >    Compiling urlencoding v2.1.3
       >    Compiling fastframe-shell v0.15.4 (https://github.com/crmne/fastframe?tag=v0.15.4#8faf6f99)
       >    Compiling fastframe-titlebar v0.15.4 (https://github.com/crmne/fastframe?tag=v0.15.4#8faf6f99)
       >    Compiling fastframe-graphics v0.15.4 (https://github.com/crmne/fastframe?tag=v0.15.4#8faf6f99)
       >    Compiling librespot-playback v0.8.0 (https://github.com/crmne/librespot?rev=3ba977f1f918582edce566cfc16617f8eccdfb1e#3ba977f1)
       >    Compiling librespot-connect v0.8.0 (https://github.com/crmne/librespot?rev=3ba977f1f918582edce566cfc16617f8eccdfb1e#3ba977f1)
       >     Finished `release` profile [optimized] target(s) in 4m 55s
       > Executing cargoInstallPostBuildHook
       > Finished cargoInstallPostBuildHook
       > Finished cargoBuildHook
       > buildPhase completed in 4 minutes 56 seconds
       > Running phase: checkPhase
       > Executing cargoCheckHook
       > cargoCheckHook flags: -j 24 --profile release --target x86_64-unknown-linux-gnu --offline --skip=soloist::tests::reclaims_a_leftover_soloist_from_this_installation --
       > error: unexpected argument '--skip' found
       >
       >   tip: to pass '--skip' as a value, use '-- --skip'
       >
       > Usage: cargo test --jobs <N> --profile <PROFILE-NAME> --target [<TRIPLE>] --offline [TESTNAME] [-- [ARGS]...]
       >
       > For more information, try '--help'.
       For full logs, run:
         nix log /nix/store/2bv030aci0xm8lssnqn6lmqk00miyrvx-spotifast-0.16.0.drv
exit=1
```
