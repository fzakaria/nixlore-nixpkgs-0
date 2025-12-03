From: "Conni2461" <Conni2461@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/impure-overlays.nix: must always yield a list
Date: Wed, 03 Dec 2025 11:10:50 +0000
Message-ID: <466860.c3606339650@nixpkgs.nixlore.dev>
In-Reply-To: <466860@nixpkgs.nixlore.dev>
References: <466860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466860#issuecomment-3606339650
X-GitHub-Login: Conni2461
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unless i am completely dumb right now this is a breaking change. We upgraded to 25.11 last week without issues but after doing a "channel bump" today, i've been debugging following issue with my overlay.

```
         at /nix/store/44lr3gsyi0na250qipz10aylz8qy2ivv-nixpkgs-25.11-small.tar.gz/nixpkgs/pkgs/top-level/default.nix:83:8:
           82|     (throwIfNot (lib.isList overlays) "The overlays argument to nixpkgs must be a list.")
           83|       (throwIfNot (lib.all lib.isFunction overlays) "All overlays passed to nixpkgs must be functions.")
             |        ^
           84|       (throwIfNot (lib.isList crossOverlays) "The crossOverlays argument to nixpkgs must be a list.")

       … while calling 'throwIfNot'
         at /nix/store/44lr3gsyi0na250qipz10aylz8qy2ivv-nixpkgs-25.11-small.tar.gz/nixpkgs/lib/trivial.nix:913:22:
          912|   */
          913|   throwIfNot = cond: msg: if cond then x: x else throw msg;
             |                      ^
          914|

       … while calling the 'throw' builtin
         at /nix/store/44lr3gsyi0na250qipz10aylz8qy2ivv-nixpkgs-25.11-small.tar.gz/nixpkgs/lib/trivial.nix:913:50:
          912|   */
          913|   throwIfNot = cond: msg: if cond then x: x else throw msg;
             |                                                  ^
          914|

       error: All overlays passed to nixpkgs must be functions.
``` 

I think this commit is bad or introduced this breaking change.

I can no longer provide a file to `nixpkgs-overlays` that returns a list of functions, which was valid for years. Can we at least check if `(import path)` is a list and only do that if its not a list?
