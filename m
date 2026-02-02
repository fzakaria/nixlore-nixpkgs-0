From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dotnetCorePackages.dotnet_10.vmr
Date: Mon, 02 Feb 2026 19:00:10 +0000
Message-ID: <479348.c3837072582@nixpkgs.nixlore.dev>
In-Reply-To: <479348@nixpkgs.nixlore.dev>
References: <479348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479348#issuecomment-3837072582
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ nix shell nixpkgs#nix-info --command nix-info --markdown
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.2.0, macOS 26.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/19n52d86cl95nj8jp5rgrh36sl762fba-source`
```

```console
$ sudo nix run github:lnl7/nix-darwin -- switch --flake ~/github/sheeeng/nix  --print-build-logs --show-trace --verbose --cores 2 --max-jobs 2 2>&1 \
| nix run nixpkgs#nix-output-monitor
...
building '/nix/store/m4hb50p7hxafs99jpjj5273l871896d5-dotnet-stage0-vmr-8.0.23.drv'...
dotnet-stage0-vmr> Running phase: unpackPhase
dotnet-stage0-vmr> unpacking source archive /nix/store/dxjsrrmccpbmkcfi4rpa91f9blkk9r9v-v8.0.123.tar.gz
dotnet-stage0-vmr> source root is dotnet-8.0.123
dotnet-stage0-vmr> /nix/store/wzadnp5h4mwc5vgdxr6rl98vcjdld040-stdenv-darwin/setup: line 1312:  9088 Killed: 9                  chmod -R u+w -- "$sourceRoot"
error: Cannot build '/nix/store/m4hb50p7hxafs99jpjj5273l871896d5-dotnet-stage0-vmr-8.0.23.drv'.
       Reason: builder failed with exit code 137.
       Output paths:
         /nix/store/fc4s7g2qjihwkdwkl50j164kqg68xxwp-dotnet-stage0-vmr-8.0.23
         /nix/store/jvky8si0f3dl8xpgr5bdy2wvladzkzqk-dotnet-stage0-vmr-8.0.23-man
       Last 4 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/dxjsrrmccpbmkcfi4rpa91f9blkk9r9v-v8.0.123.tar.gz
       > source root is dotnet-8.0.123
       > /nix/store/wzadnp5h4mwc5vgdxr6rl98vcjdld040-stdenv-darwin/setup: line 1312:  9088 Killed: 9                  chmod -R u+w -- "$sourceRoot"
       For full logs, run:
         nix log /nix/store/m4hb50p7hxafs99jpjj5273l871896d5-dotnet-stage0-vmr-8.0.23.drv
error: Cannot build '/nix/store/q7nyqg5308vvqbsxkji041s6rcrkjnwc-dotnet-stage0-sdk-8.0.123.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/3xkarnz3frh2qxw3h1a0q1h4ac5n0as7-dotnet-stage0-sdk-8.0.123-artifacts
         /nix/store/alzgcxap9mwgdsvk72cb7svi99h6lkl7-dotnet-stage0-sdk-8.0.123
         /nix/store/fhr3id5bm1fd9iidczk9rgc54m9pyn7p-dotnet-stage0-sdk-8.0.123-man
error: Cannot build '/nix/store/4mjf5sjdj68vc8shc8ssvxahwvgh6b13-dotnet-vmr-8.0.23.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/d0yxlp203hmjbk6ydfidpzsr50cwciqi-dotnet-vmr-8.0.23
         /nix/store/px6zc37z4i61kb9sxax7gj3y188dsipr-dotnet-vmr-8.0.23-man
error: Cannot build '/nix/store/59i5zvmzn44a6yzlm1fff6abahxbxpds-dotnet-aspnetcore-runtime-8.0.23.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/flg386n2z55i1wk9yfkjr9rsfwr9855k-dotnet-aspnetcore-runtime-8.0.23-man
         /nix/store/h27vclhs871grn5n0y3sdvkf2cnf1h4s-dotnet-aspnetcore-runtime-8.0.23
error: Cannot build '/nix/store/lvrx9slci0acsl8pa915ibaxh7zsfj4a-dotnet-runtime-8.0.23.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/v4lcb8hrlz0dz5ibmfd564i57b0p6lng-dotnet-runtime-8.0.23
         /nix/store/w18wkr05iii0q2insg0nfg87w2svndy8-dotnet-runtime-8.0.23-man
error: Cannot build '/nix/store/xinaszcn495d7qkjizmm86y3czvq6qij-dotnet-aspnetcore-runtime-wrapped-8.0.23.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/04sj2i03kmc6d8bg8vsd0yx2xcs8mhns-dotnet-aspnetcore-runtime-wrapped-8.0.23
         /nix/store/09y4ikl95ib6hfl3wd54wk8bqjiy2m8q-dotnet-aspnetcore-runtime-wrapped-8.0.23-man
error: Cannot build '/nix/store/lbqnm088xs6ld7222gx8lcwnpbvvvvmj-dotnet-sdk-8.0.417.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/vazw2msrb9anhxpa4k96ff92nh5566g6-dotnet-sdk-8.0.417
error: Cannot build '/nix/store/k6pb2qm65jcxvz9b3m4vcfpscylar58z-dotnet-sdk-wrapped-8.0.417.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/xv8c366w4fz1a7kpl492cfk5vyvk5ci1-dotnet-sdk-wrapped-8.0.417
error: Cannot build '/nix/store/xwc2z404f2q28afd78dfqmnrk28hlpav-pre-commit-4.5.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/j5pi70fd5x4qjcvdvk2bac03zl9wwims-pre-commit-4.5.1
         /nix/store/vcixf2jrwjq8b97aws4l51fliwbb2lfl-pre-commit-4.5.1-dist
error: Cannot build '/nix/store/52ma35kdra3bq0dcfil4204pfyh6ark2-home-manager-applications.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/qnhmypg9p136p2p0yjm4nb1gd42ca7g1-home-manager-applications
error: Cannot build '/nix/store/ky2i32rqnn26i3cpma44am95764fwnpv-home-manager-fonts.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/aljjjd09s8rp1m7nymblrc0n7463mv46-home-manager-fonts
error: Cannot build '/nix/store/20vljx30w5zwwbpg0jbwx56wn3pns126-home-manager-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/y0psm9vz99xhxg9l55y52j58n19zwj7f-home-manager-path
error: Cannot build '/nix/store/ll0hc47w71cdg4szn386bgy2drcsky3j-home-manager-generation.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/2xcbvjszwvww3xp83pn1i53i4mbzk71d-home-manager-generation
error: Cannot build '/nix/store/qmy6s6lfxrd6h3xm9b525gmclda4zxbc-user-environment.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/973y2vz08x0s34mvg8s701nvb27bz9w0-user-environment
error: Cannot build '/nix/store/l2zr3gm3mwi45yr1ph9x0p8rbhnd2m7m-activation-leonardlee.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/1y9ssfrrga51zj3v6n6yb3fcl2milp90-activation-leonardlee
❌ git+file:///Users/leonardlee/github/sheeeng/nix#darwinConfigurations.TP95V9LWWL.system
error: Cannot build '/nix/store/q77fy8zd71jinmn4s8wxnf3h6lakzwx1-darwin-system-26.05.0fc4e7a.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/iqgccyakilm1pm6x1nl24wmph21i8fkg-darwin-system-26.05.0fc4e7a
┏━ Dependency Graph:
 ⋮ 
┃                         ┌─ ⏸ dotnet-vmr-8.0.23
┃                      ┌─ ⏸ dotnet-aspnetcore-runtime-8.0.23
┃                   ┌─ ⏸ dotnet-aspnetcore-runtime-wrapped-8.0.23
┃                ┌─ ⏸ dotnet-sdk-8.0.417
┃             ┌─ ⏸ dotnet-sdk-wrapped-8.0.417
┃          ┌─ ⏸ pre-commit-4.5.1
┃       ┌─ ⏸ home-manager-path
┃    ┌─ ⏸ user-environment
┃ ┌─ ⏸ etc
┃ ⏸ darwin-system-26.05.0fc4e7a
┣━━━ Builds          
┗━ ∑ ⏵ 1 │ ✔ 0 │ ⏸ 21 │ Finished at 19:53:29 after 2m3s
```
