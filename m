From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages_7/10.aotriton: add filtered log build log output
Date: Mon, 07 Dec 2026 11:28:29 +0000
Message-ID: <598716.c7480590416@nixpkgs.nixlore.dev>
In-Reply-To: <598716@nixpkgs.nixlore.dev>
References: <598716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598716#issuecomment-7480590416
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems like ninja hook uses `TERM=dumb`, that's why we have no weird logs issues in packages without custom `installPhase`

https://github.com/NixOS/nixpkgs/blob/d3d76c07a2a1ef75ce0a21ba3f927c40dd253821/pkgs/by-name/ni/ninja/setup-hook.sh#L71

smart terminal mode is also disabled when piping, so can't we just do this

```bash
  installPhase = ''
    runHook preInstall
    # hydra's 64 MiB log limit workaround
    ninja -j$NIX_BUILD_CORES install \
      | awk '/^\[[0-9]+\/[0-9]+\] / && ++n % 1000 { next } { print; fflush() }'
    runHook postInstall
  '';
```

instead of storing all logs on disk via `tee`? Every 1000th progress line will be printed, and fail lines are not filtered

(btw, did you miss the `install` target in your pr? `NINJA_STATUS="PROGRESS [%f/%t]" ninja -v -j$NIX_BUILD_CORES \` has no install)
