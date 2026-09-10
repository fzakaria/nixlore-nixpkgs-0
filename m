From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] immich: 3.1.0 -> 3.2.0
Date: Thu, 10 Sep 2026 17:50:26 +0000
Message-ID: <561952.c5623027186@nixpkgs.nixlore.dev>
In-Reply-To: <561952@nixpkgs.nixlore.dev>
References: <561952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561952#issuecomment-5623027186
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding sharp, I think this is related to a change in [sharp 0.35.0](https://sharp.pixelplumbing.com/changelog/v0.35.0/) where the `install` script was removed:
> Breaking: Remove install script. If prebuilt platform-specific binaries are unavailable, use [WebAssembly](https://sharp.pixelplumbing.com/install/#webassembly) or [build from source](https://sharp.pixelplumbing.com/install/#building-from-source) manually.

I came across this on a package I have in my dotfiles: https://github.com/diogotcorreia/dotfiles/commit/235ec11b23bfacddc3431800411fc0c5bc6358c6

Seems like we need to force sharp to actually run the build script, and then we need to work around `pnpm deploy` not copying it.
Not sure if the solution on my dotfiles is the best, but it hopefully at least guides you in the right direction.

EDIT: in the PR you linked, the `Dockerfile` is changed to:
```
  pnpm --filter immich --prod --no-optional deploy /output/server-pruned && \
  SHARP_FORCE_GLOBAL_LIBVIPS=true pnpm --dir /output/server-pruned/node_modules/sharp exec npm run build
```

Maybe we could do something similar? It does seem pretty ugly to build something in the `installPhase` tho.

---

PS: given I often (gladly!) help with maintaining the immich package, would you mind adding me to `meta.maintainers` as well? :)
