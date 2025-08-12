From: "pborzenkov" <pborzenkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/calibre-web: fix book cover not showing up due to cache directory defaults to cps path under /nix/store/
Date: Tue, 12 Aug 2025 13:04:11 +0000
Message-ID: <432604.c3179251249@nixpkgs.nixlore.dev>
In-Reply-To: <432604@nixpkgs.nixlore.dev>
References: <432604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432604#issuecomment-3179251249
X-GitHub-Login: pborzenkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stepbrobd

> But state directory (by default) is also an absolute path though, maybe this was able to pass because of calibre-web itself will try to create it on its own?

The `StateDirectory` unit parameter is only defined if `cfg.dataDir` doesn't start with `/`: https://github.com/NixOS/nixpkgs/blob/374cdcf86477b93444e77f9cc3593c24b7e90165/nixos/modules/services/web-apps/calibre-web.nix#L182-L184
Otherwise the directory is created via `systemd` temp files: https://github.com/NixOS/nixpkgs/blob/374cdcf86477b93444e77f9cc3593c24b7e90165/nixos/modules/services/web-apps/calibre-web.nix#L126

In both cases the actual path that's passed to `calibre-web` is absolute: https://github.com/NixOS/nixpkgs/blob/374cdcf86477b93444e77f9cc3593c24b7e90165/nixos/modules/services/web-apps/calibre-web.nix#L10

So for `CacheDirectory` you can specify `calibre-web`, but set `CACHE_DIR` environment variable to `/var/cache/calibre-web`.
