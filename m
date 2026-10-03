From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chatgpt: support linux
Date: Sat, 03 Oct 2026 18:13:44 +0000
Message-ID: <551713.rc4174278298@nixpkgs.nixlore.dev>
In-Reply-To: <551713.patch.5bd179da8ae6@nixpkgs.nixlore.dev>
References: <551713@nixpkgs.nixlore.dev> <551713.patch.5bd179da8ae6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551713#discussion_r4174278298
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chatgpt/package.nix b/pkgs/by-name/ch/chatgpt/package.nix
> @@ -1,49 +1,246 @@
> [...]
>    strictDeps = true;
>    __structuredAttrs = true;
>  
> +  postPatch = lib.optionalString isLinux ''
> +    # autoPatchelf moves PT_INTERP beyond detect-libc's 2 KiB scan. Its
> +    # process.report fallback trips Electron's CFI, so use the glibc watcher.
> +    grep -aFq 'const family = familySync();' usr/lib/chatgpt/resources/app.asar
> +    sed -i "s|const family = familySync();|const family = 'glibc'     ;|" usr/lib/chatgpt/resources/app.asar

The current code seems brittle, and we should be able to add musl support pretty easily.

```suggestion
    # autoPatchelf moves PT_INTERP beyond detect-libc's 2 KiB limit.
    # Its process.report fallback crashes Electron.
    asar extract usr/lib/chatgpt/resources/app.asar app
    substituteInPlace app/node_modules/@parcel/watcher/index.js \
      --replace-fail 'const family = familySync();' "const family = '${stdenvNoCC.hostPlatform.libc}';"
    # Don't pack packages that were originally unpacked
    unpackedDirs="$(
      # Only descend into @scope directories
      find usr/lib/chatgpt/resources/app.asar.unpacked/node_modules \
        -mindepth 1 -maxdepth 2 \
        ! -name '@*' -printf '%P\n' -prune |
        paste -sd,
    )"
    asar pack app usr/lib/chatgpt/resources/app.asar \
      --unpack-dir "node_modules/{$unpackedDirs}"
```
