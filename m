From: "Ai-Ya-Ya" <Ai-Ya-Ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskellPackages.reanimate: unbreak
Date: Tue, 24 Feb 2026 12:52:32 +0000
Message-ID: <475922.rc2846942567@nixpkgs.nixlore.dev>
In-Reply-To: <475922.rc2845688461@nixpkgs.nixlore.dev>
References: <475922@nixpkgs.nixlore.dev> <475922.rc2845688461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475922#discussion_r2846942567
X-GitHub-Login: Ai-Ya-Ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2444,6 +2444,52 @@ with haskellLib;
> [...]
> +        pservers-grad-14-b.svg \
> +        pservers-grad-15-b.svg \
> +        pservers-grad-16-b.svg \
> +        pservers-grad-22-b.svg \
> +      ; do
> +        mv test/bad/$f test/good/$f
> +      done
> +    '';

The patch is supposed to move the files, but they don't. If I comment out this manual moving and build with

```bash
nix-build --show-trace --no-out-link -K -A  haskellPackages.reanimate-svg --arg config '{ allowBroken = true; }'
```

the tests fail, and when I go into the failed build directory, I see that the relevant test files have not actually been moved:

```bash
test> eza -l -g --icons bad | rg "filters-displace-02-f.svg" # supposed to be moved to good
.rwxr-xr-x 5.3k nixbld1 nixbld  9 Sep  2001 filters-displace-02-f.svg
test> eza -l -g --icons good | rg "animate-elem-32-t.svg" # supposed to be moved to bad
.rwxr-xr-x  9.0k nixbld1 nixbld  9 Sep  2001 animate-elem-32-t.svg
```

It seems like renaming is not supported by Nix patches. Basically none of these patches apply: 

```git
 test/{good => bad}/animate-elem-32-t.svg     |   0
 test/{good => bad}/fonts-desc-02-t.svg       |   0
 test/{good => bad}/shapes-ellipse-02-t.svg   |   0
 test/{good => bad}/shapes-intro-01-t.svg     |   0
 test/{good => bad}/styling-css-06-b.svg      |   0
 test/{good => bad}/text-intro-05-t.svg       |   0
 test/{bad => good}/filters-displace-02-f.svg |   0
 test/{bad => good}/filters-gauss-01-b.svg    |   0
 test/{bad => good}/masking-mask-01-b.svg     |   0
 test/{bad => good}/painting-render-01-b.svg  |   0
 test/{bad => good}/pservers-grad-04-b.svg    |   0
 test/{bad => good}/pservers-grad-05-b.svg    |   0
 test/{bad => good}/pservers-grad-07-b.svg    |   0
 test/{bad => good}/pservers-grad-08-b.svg    |   0
 test/{bad => good}/pservers-grad-09-b.svg    |   0
 test/{bad => good}/pservers-grad-10-b.svg    |   0
 test/{bad => good}/pservers-grad-11-b.svg    |   0
 test/{bad => good}/pservers-grad-12-b.svg    |   0
 test/{bad => good}/pservers-grad-14-b.svg    |   0
 test/{bad => good}/pservers-grad-15-b.svg    |   0
 test/{bad => good}/pservers-grad-16-b.svg    |   0
 test/{bad => good}/pservers-grad-22-b.svg    |   0
 30 files changed, 658 insertions(+), 553 deletions(-)
 rename test/{good => bad}/animate-elem-32-t.svg (100%)
 rename test/{good => bad}/fonts-desc-02-t.svg (100%)
 rename test/{good => bad}/shapes-ellipse-02-t.svg (100%)
 rename test/{good => bad}/shapes-intro-01-t.svg (100%)
 rename test/{good => bad}/styling-css-06-b.svg (100%)
 rename test/{good => bad}/text-intro-05-t.svg (100%)
 rename test/{bad => good}/filters-displace-02-f.svg (100%)
 rename test/{bad => good}/filters-gauss-01-b.svg (100%)
 rename test/{bad => good}/masking-mask-01-b.svg (100%)
 rename test/{bad => good}/painting-render-01-b.svg (100%)
 rename test/{bad => good}/pservers-grad-04-b.svg (100%)
 rename test/{bad => good}/pservers-grad-05-b.svg (100%)
 rename test/{bad => good}/pservers-grad-07-b.svg (100%)
 rename test/{bad => good}/pservers-grad-08-b.svg (100%)
 rename test/{bad => good}/pservers-grad-09-b.svg (100%)
 rename test/{bad => good}/pservers-grad-10-b.svg (100%)
 rename test/{bad => good}/pservers-grad-11-b.svg (100%)
 rename test/{bad => good}/pservers-grad-12-b.svg (100%)
 rename test/{bad => good}/pservers-grad-14-b.svg (100%)
 rename test/{bad => good}/pservers-grad-15-b.svg (100%)
 rename test/{bad => good}/pservers-grad-16-b.svg (100%)
 rename test/{bad => good}/pservers-grad-22-b.svg (100%)
```

I'll add a comment explaining this. 

Likewise, please see a discussion with maralorn above for why a test needed to be manually deleted in `reanimate` (although that was for different reasons). 

You talk as if the patch and renaming is expected to work. Am I doing something wrong?
