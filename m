From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: disable enableDefaultPie when !hasSharedLibraries
Date: Thu, 23 Oct 2025 13:52:58 +0000
Message-ID: <452791.r3370077484@nixpkgs.nixlore.dev>
In-Reply-To: <452791@nixpkgs.nixlore.dev>
References: <452791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452791#pullrequestreview-3370077484
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Basically it seems wrong that we set `!hasSharedLibraries` when `isStatic`. `lib/systems/default.nix` says:

```nix
        # The difference between `isStatic` and `hasSharedLibraries` is mainly the
        # addition of the `staticMarker` (see make-derivation.nix).  Some
        # platforms, like embedded machines without a libc (e.g. arm-none-eabi)
        # don't support dynamic linking, but don't get the `staticMarker`.
        # `pkgsStatic` sets `isStatic=true`, so `pkgsStatic.hostPlatform` always
        # has the `staticMarker`.
```

so perhaps that is intentional, and we shouldn’t even imagine the idea of dynamic executables on an `isStatic` platform. But I prefer to think of `pkgsStatic` as setting a default, instead, in the same way that we can build static libraries in the main package set; I suppose the disadvantage is that dependencies might “creep in” accidentally, though without a dynamic libc that seems unlikely. Not sure if Alyssa has opinions.

Anyway, I think this is fine, and if we want to keep passing this to `pkgsStatic`, we should adjust the definition of `hasSharedLibraries` instead.

Can I nerd‐snipe you into trying to adjust `-static` to `-static-pie` in `pkgs/stdenv/adapters.nix` next? 😆

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
