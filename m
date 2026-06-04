From: "daylinmorgan" <daylinmorgan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nim-unwrapped-2_2: drop pcre
Date: Thu, 04 Jun 2026 21:10:56 +0000
Message-ID: <525960.c4626131024@nixpkgs.nixlore.dev>
In-Reply-To: <525960@nixpkgs.nixlore.dev>
References: <525960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525960#issuecomment-4626131024
X-GitHub-Login: daylinmorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  if someone wants to implement it themselves they can easily override patches

Since `pcre` would only be a runtime dep I think overriding the patches (and propagating it out or through `buildNimPackage`) is significantly more work for novice users than inclusion of a different `pcre` derivation to a packages `buildInputs`.

I do think users are likely to ignore an a `{.warning.}` message. Perhaps we could instead patch `std/pcre` with a `{.fatal.}` guarded by a define (i.e. `when not defined(enablePcre): {.fatal: "..., to enable use -d:enablePcre".}` or something  along those lines). Then overriding in `buildNimPackage` is just a matter of an additional item on `nimFlags`.

FWIW to drop `pcre` from `nim-unwrapped` we will also need to prevent `koch` from building `nimgrep` which makes use of `std/re`. 

I ran nixpkgs-review locally when using a patch with `{.fatal.}` and a few more packages I think not picked up in the original issue will no longer compile:

- nitter 
- nrpl 
- promexplorer 
- taskopen

Additionally `min` which was picked up on https://github.com/NixOS/nixpkgs/issues/356387 will fail to compile but it's currently unmaintained.
