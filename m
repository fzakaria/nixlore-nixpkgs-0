From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sable-unwrapped: init at 1.19.4
Date: Mon, 06 Jul 2026 15:14:15 +0000
Message-ID: <510892.c4894423384@nixpkgs.nixlore.dev>
In-Reply-To: <510892@nixpkgs.nixlore.dev>
References: <510892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510892#issuecomment-4894423384
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds fine on my aarch64-darwin machine, but I vaguely remember seeing that same `getaddrinfo ENOTFOUND localhost` error before while packaging this...

relevant logs from nixpkgs-review-gha:
```
2026-07-04T19:12:02.8169300Z sable-unwrapped> Running phase: buildPhase
2026-07-04T19:12:03.0343930Z sable-unwrapped> 
2026-07-04T19:12:03.0344270Z sable-unwrapped> > sable@1.18.3 build /nix/build/nix-7115-1970000351/source
2026-07-04T19:12:03.0344600Z sable-unwrapped> > vite build
2026-07-04T19:12:03.0344780Z sable-unwrapped> 
2026-07-04T19:12:04.2925320Z sable-unwrapped> vite v7.3.5 building client environment for production...
2026-07-04T19:12:04.3347590Z sable-unwrapped> node:internal/dns/promises:88
2026-07-04T19:12:04.3348030Z sable-unwrapped>     this.reject(new DNSException(err, 'getaddrinfo', this.hostname));
2026-07-04T19:12:04.3348460Z sable-unwrapped>                 ^
2026-07-04T19:12:04.3348650Z sable-unwrapped> 
2026-07-04T19:12:04.3348860Z sable-unwrapped> Error: getaddrinfo ENOTFOUND localhost
2026-07-04T19:12:04.3349290Z sable-unwrapped>     at GetAddrInfoReqWrap.onlookup [as oncomplete] (node:internal/dns/promises:88:17) {
2026-07-04T19:12:04.3349700Z sable-unwrapped>   errno: -3008,
2026-07-04T19:12:04.3349910Z sable-unwrapped>   code: 'ENOTFOUND',
2026-07-04T19:12:04.3350120Z sable-unwrapped>   syscall: 'getaddrinfo',
2026-07-04T19:12:04.3350340Z sable-unwrapped>   hostname: 'localhost'
2026-07-04T19:12:04.3350600Z sable-unwrapped> }
2026-07-04T19:12:04.3350750Z sable-unwrapped> 
2026-07-04T19:12:04.3351090Z sable-unwrapped> Node.js v24.16.0
2026-07-04T19:12:04.4043970Z sable-unwrapped>  ELIFECYCLE  Command failed with exit code 1.
```
