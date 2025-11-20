From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] immich: 2.2.3 -> 2.3.1
Date: Thu, 20 Nov 2025 10:26:10 +0000
Message-ID: <463349.rc2545331874@nixpkgs.nixlore.dev>
In-Reply-To: <463349.patch.9e758ac3ffa0@nixpkgs.nixlore.dev>
References: <463349@nixpkgs.nixlore.dev> <463349.patch.9e758ac3ffa0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463349#discussion_r2545331874
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
> @@ -194,12 +194,15 @@ stdenv.mkDerivation (finalAttrs: {
>        -o -name '*.target.mk' \
>      \) -exec rm -r {} +
>  
> -    mkdir -p "$packageOut/build"
> +    mkdir -p "$packageOut/build/corePlugin"
> +    cp plugins/manifest.json "$packageOut/build/corePlugin"

Aren't we missing the `corePlugin/dist` directory?
https://github.com/immich-app/immich/blob/v2.3.1/server/Dockerfile#L82

Going into the official docker container (`docker run --rm -it ghcr.io/immich-app/immich-server:v2.3.1 bash`):
```
root@1813459a2822:/build/corePlugin# ls -laR
.:
total 8
drwxr-xr-x 1 root root    3 Nov 20 02:19 .
drwxr-xr-x 1 root root    3 Nov 20 02:19 ..
drwxr-xr-x 2 root root    5 Nov 19 03:11 dist
-rw-r--r-- 1 root root 3351 Nov 19 03:00 manifest.json

./dist:
total 989
drwxr-xr-x 2 root root       5 Nov 19 03:11 .
drwxr-xr-x 1 root root       3 Nov 20 02:19 ..
-rw-r--r-- 1 root root    2706 Nov 19 03:11 index.js
-rw-r--r-- 1 root root    3174 Nov 19 03:11 index.js.map
-rw-r--r-- 1 root root 2250430 Nov 19 03:11 plugin.wasm
```

While we only have the manifest:
```
[nix-shell:~/.cache/nixpkgs-review/pr-463349/results/immich-x86_64-linux/lib/node_modules/immich/build/corePlugin]$ ls -la
total 15
dr-xr-xr-x 2 root root    3 Jan  1  1970 .
dr-xr-xr-x 3 root root    6 Jan  1  1970 ..
-r--r--r-- 3 root root 3351 Jan  1  1970 manifest.json
```

The manifest references the `dist/plugin.wasm` file, so it's probably needed in some way.

EDIT:
logs of `immich.tests.immich-x86_64-linux` show:
```
machine # [   47.572855] immich[1121]: [Nest] 1121  - 11/20/2025, 10:19:21 AM   ERROR [Api:Error: ENOENT: no such file or directory, open '/nix/store/riabk7qhfgb9f8fixgw9q42vg19bahb5-immich-2.3.1/lib/node_modules/immich/build/corePlugin/dist/plugin.wasm'] Failed to load plugin immich-core:
```
