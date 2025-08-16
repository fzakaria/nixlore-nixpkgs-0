From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: fetch SSH submodules as HTTPS
Date: Sat, 16 Aug 2025 20:02:28 +0000
Message-ID: <433681.c3193879679@nixpkgs.nixlore.dev>
In-Reply-To: <433681@nixpkgs.nixlore.dev>
References: <433681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433681#issuecomment-3193879679
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As @philiptaron said, I think this is the wrong approach to the problem.  Changing the contents of `.gitmodules` files with a sed command seems very fragile to me, and doing it automatically seems likely to cause unexpected and difficult-to-track-down bugs when `fetchgit` tries to fetch from an unexpected address.

Providing the ability for `fetchgit` users to set the Git configuration seems much safer to me, as that'd let users explicitly request this behaviour.

Indeed, I think this is already possible by using the `preFetch` hook to `fetchgit`; something like this (untested):

```
preFetch = ''
  git () {
      command git -c url.https://github.com/.insteadOf=ssh://git@github.com/ "$@"
  }
'';
```

(Other approaches include setting `GIT_CONFIG_GLOBAL` to a temporary file and populating that with the `url.x.insteadOf` config, or using `GIT_CONFIG_COUNT`/`GIT_CONFIG_KEY_n`/`GIT_CONFIG_VALUE_n` environment variables, or overriding the git derivation that `fetchgit` uses to be a wrapper that adds the `-c key=value` arguments to the standard git executable.)

None of those are super user-friendly at the moment, but providing _a_ mechanism to set Git configuration seems a safer and clearer approach.  And given that, I wouldn't be at all surprised to have some sensible-for-us defaults in that configuration, too.
