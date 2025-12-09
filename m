From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] build-support/php: improve PHP builder stability
Date: Tue, 09 Dec 2025 07:22:09 +0000
Message-ID: <459254.c3630725153@nixpkgs.nixlore.dev>
In-Reply-To: <459254@nixpkgs.nixlore.dev>
References: <459254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459254#issuecomment-3630725153
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have a couple failures while building locally:
> 
> ```
> building '/nix/store/i95f2zw0z3p5y3nxs1v2yk4lcyjxkbys-php-parallel-lint-1.4.0.drv'...
> error: hash mismatch in fixed-output derivation '/nix/store/g874xr1z2z1jx05icg34vj9389jn5smi-psysh-composer-vendor-0.12.7.drv':
>          specified: sha256-X0yD7F4JAR32eqdGr8q3jUGLccj3ZK3dIWqBQNhA6SM=
>             got:    sha256-Kpd0QZW2+MWDVoOmH02y7V1Na4+w1XyOjUdy4BFM+aU=
> error: 1 dependencies of derivation '/nix/store/8fxyy4d6iyd5md6aspsj2m46617mc85s-psysh-0.12.7.drv' failed to build
> ```
> 
> ```
> error: builder for '/nix/store/6riczd7czy2zp9cv6bcchqbhi1cc3shm-firefly-iii-6.4.9.drv' failed with exit code 127;
>        last 25 log lines:
>        > node_modules/vue-loader/node_modules/json5/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/l85fis49agvp5q1ild1rfh4rrgmn92sr-nodejs-22.21.1/bin/node"
>        > node_modules/vue-style-loader/node_modules/json5/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/l85fis49agvp5q1ild1rfh4rrgmn92sr-nodejs-22.21.1/bin/node"
>        > node_modules/webpack-cli/bin/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/l85fis49agvp5q1ild1rfh4rrgmn92sr-nodejs-22.21.1/bin/node"
>        > node_modules/which/bin/node-which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/l85fis49agvp5q1ild1rfh4rrgmn92sr-nodejs-22.21.1/bin/node"
>        > node_modules/yaml/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/l85fis49agvp5q1ild1rfh4rrgmn92sr-nodejs-22.21.1/bin/node"
>        > node_modules/babel-plugin-polyfill-corejs2/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/l85fis49agvp5q1ild1rfh4rrgmn92sr-nodejs-22.21.1/bin/node"
>        > node_modules/concat/bin/concat: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/l85fis49agvp5q1ild1rfh4rrgmn92sr-nodejs-22.21.1/bin/node"
>        > node_modules/make-dir/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/l85fis49agvp5q1ild1rfh4rrgmn92sr-nodejs-22.21.1/bin/node"
>        > node_modules/miller-rabin/bin/miller-rabin: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/l85fis49agvp5q1ild1rfh4rrgmn92sr-nodejs-22.21.1/bin/node"
>        > node_modules/patch-package/index.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/l85fis49agvp5q1ild1rfh4rrgmn92sr-nodejs-22.21.1/bin/node"
>        > node_modules/terser/bin/terser: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/l85fis49agvp5q1ild1rfh4rrgmn92sr-nodejs-22.21.1/bin/node"
>        > node_modules/terser/bin/uglifyjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/l85fis49agvp5q1ild1rfh4rrgmn92sr-nodejs-22.21.1/bin/node"
>        > rebuilt dependencies successfully
>        > patching script interpreter paths in node_modules
>        > Finished npmConfigHook
>        > Running phase: updateAutotoolsGnuConfigScriptsPhase
>        > Running phase: configurePhase
>        > Running phase: composerInstallConfigureHook
>        > Setting COMPOSER_ROOT_VERSION to 6.4.9
>        > Finished phase: composerInstallConfigureHook
>        > no configure script, doing nothing
>        > Running phase: buildPhase
>        > Running phase: composerInstallBuildHook
>        > Setting some required environment variables for Composer...
>        > /nix/store/w7dfgbk5jq4zwwq92q0b4a8b309dwgb9-php-script-utils/bin/php-script-utils: line 25: composer: command not found
>        For full logs, run:
>          nix log /nix/store/6riczd7czy2zp9cv6bcchqbhi1cc3shm-firefly-iii-6.4.9.drv
> ```
> 
> ```
> error: fixed-output derivations must not reference store paths: '/nix/store/6r437bkjgjbp5x80jxqrx1883wb1wzq2-kimai-composer-vendor-2.44.0.drv' references 1 distinct paths, e.g. '/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3'
> error: 1 dependencies of derivation '/nix/store/wb1d0hqvh6162xyxcrhc9c4pndcl1afn-kimai-2.44.0.drv' failed to build
> building '/nix/store/yk6ws64m3rqmhg4ckg9ij0fz4mmkxqcc-pixelfed-0.12.6.drv'...
> building '/nix/store/lsk8wpfr35by523swkjd914h530ra0s9-vimplugin-phpactor-2025.10.17.0.drv'...
> copying path '/nix/store/chy0b7b0xh2rwg0zzv67rg3slk56h3rq-npm-config-hook' from 'https://cache.nixos.org'...
> building '/nix/store/x8lkbd8cakliglc44hbpx97dz71l54z6-part-db-1.14.5.drv'...
> building '/nix/store/jds8f2y7rpj0bxnz261iz0aqdmbww85n-snipe-it-8.3.6.drv'...
> building '/nix/store/0ab35iyghgsn6zq2a226pnhjnhi667l6-librenms-25.10.0.drv'...
> error: fixed-output derivations must not reference store paths: '/nix/store/nzxjp69k35k5mzrjcp2za1njm0c9k9n1-phpstan-composer-vendor-2.1.32.drv' references 1 distinct paths, e.g. '/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3'
> error: 1 dependencies of derivation '/nix/store/nz9z10zllgff12p7dlgnjlrnjvgxrxyp-phpstan-2.1.32.drv' failed to build
> ```

It should be fixed by now. Thanks to the issue with `firefly-iii`, I discovered a bug in the implementation and fixed them.

Feel free to test this thing again.
