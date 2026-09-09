From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omp: init at 18.1.17
Date: Wed, 09 Sep 2026 19:07:12 +0000
Message-ID: <552262.rc3972056551@nixpkgs.nixlore.dev>
In-Reply-To: <552262.patch.e59c449fab5d@nixpkgs.nixlore.dev>
References: <552262@nixpkgs.nixlore.dev> <552262.patch.e59c449fab5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552262#discussion_r3972056551
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omp/package.nix b/pkgs/by-name/om/omp/package.nix
> @@ -0,0 +1,226 @@
> [...]
> +    runHook preInstall
> +
> +    mkdir -p $out/lib/omp
> +    cp -R packages python node_modules $out/lib/omp/
> +    chmod -R u+w $out/lib/omp
> +
> +    # Prune foreign binaries to eliminate dead code and prevent autoPatchelf issues
> +    find $out/lib/omp/node_modules -type d \( -name '*musl*' -o -name '*sunos*' -o -name '*win32*' \) -exec rm -rf {} +

```suggestion
    find $out/lib/omp/node_modules -type d \( ${
      lib.concatStringsSep " -o " (
        lib.map (n: "-name '*${n}*'") (
          [
            "musl"
            "sunos"
            "win32"
            "aix"
            "openbsd"
            "freebsd"
          ]
          ++ lib.optionals stdenv.hostPlatform.isDarwin [
            "linux"
            "x64"
          ]
          ++ lib.optionals stdenv.hostPlatform.isLinux [
            "darwin"
          ]
          ++ lib.optionals stdenv.hostPlatform.isx86_64 [
            "arm64"
          ]
        )
      )
    } \) -exec rm -rf {} +
```

A bit wordier, but this saves hundreds of megabytes.
