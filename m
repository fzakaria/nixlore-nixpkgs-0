From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgadmin4: 9.14 -> 9.18
Date: Sun, 04 Oct 2026 08:03:08 +0000
Message-ID: <569309.c5977935784@nixpkgs.nixlore.dev>
In-Reply-To: <569309@nixpkgs.nixlore.dev>
References: <569309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569309#issuecomment-5977935784
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The failures are consistent on my weaker hardware (a laptop), with the following OOM error:
>
> ```
> error: builder for '/nix/store/j4big61zdmzr5w1r83j5gypprnk5wsqy-pgadmin-9.18.drv' failed with exit code 1;
>        last 25 log lines:
>        > ➤ YN0000: │ ttf2woff2@npm:4.0.5 STDERR gyp info spawn args [ 'BUILDTYPE=Release', '-C', 'build' ]
>        > ➤ YN0000: │ ttf2woff2@npm:4.0.5 STDERR gyp info ok
>        > ➤ YN0000: └ Completed in 23s 854ms
>        > ➤ YN0000: · Done with warnings in 25s 108ms
>        > finished yarnBerryConfigHook
>        > Browserslist: browsers data (caniuse-lite) is 7 months old. Please run:
>        >   npx update-browserslist-db@latest
>        >   Why you should do it regularly: https://github.com/browserslist/update-db#readme
> 
>        > <--- Last few GCs --->
>        >
>        > [1904:0x5555592e6000]    93333 ms: Mark-Compact 2031.4 (2062.1) -> 2025.1 (2062.6) MB, pooled: 4 MB, 834.54 / 0.00 ms  (average mu = 0.187, current mu = 0.051) allocation failure; scavenge might not succeed
>        > [1904:0x5555592e6000]    94103 ms: Mark-Compact (reduce) 2032.7 (2062.9) -> 2027.5 (2049.9) MB, pooled: 0 MB, 673.06 / 0.00 ms  (+ 1.3 ms in 9 steps since start of marking, biggest step 1.1 ms, walltime since start of marking 680 ms) (average mu = 0.160,
>        > FATAL ERROR: Reached heap limit Allocation failed - JavaScript heap out of memory
>        > ----- Native stack trace -----
>        >
>        >  1: 0x5555559c6298  [webpack]
>        >  2: 0x55555575692a node::OOMErrorHandler(char const*, v8::OOMDetails const&) [webpack]
>        >  3: 0x555555d92c08  [webpack]
>        >  4: 0x5555560a2147  [webpack]
>        >  5: 0x5555560ba61a  [webpack]
>        >  6: 0x555556080d91  [webpack]
>        >  7: 0x555556052249  [webpack]
>        >  8: 0x555556614d7d  [webpack]
>        >  9: 0x7fffd3e769b6
> ```
>
> This failure may not be relevant/may already be present in previous versions. The system does still have memory remaining (~11/14.5GiB actual RAM used, with SWAP space remaining as well).
>
> If this _is_ irrelevant, feel free to disregard.

Good question about the relevance. I haven't seen this error before.
Right now I would argue that if hydra builds it, it doesn't matter for weaker hardware (and my hardware isn't powerful by any means).
If this continues to happen we'll need to investigate further
