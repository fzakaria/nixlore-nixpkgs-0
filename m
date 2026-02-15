From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncps: 0.8.4 -> 0.8.5
Date: Sun, 15 Feb 2026 18:41:47 +0000
Message-ID: <490671.c3904976334@nixpkgs.nixlore.dev>
In-Reply-To: <490671@nixpkgs.nixlore.dev>
References: <490671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490671#issuecomment-3904976334
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On aarch64-darwin it's failing

```
[nix-shell:~/.cache/nixpkgs-review/pr-490671/nixpkgs]$ nix build .#ncps -L
warning: unknown setting 'eval-cores'
warning: unknown setting 'lazy-trees'
source> structuredAttrs is enabled
source>
source> trying https://github.com/kalbasit/ncps/archive/refs/tags/v0.8.5.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
source> 100 392178   0 392178   0     0 568460     0  --:--:-- --:--:-- --:--:-- 935985
source> unpacking source archive /nix/var/nix/builds/nix-7827-3263432578/download.tar.gz
error: fixed-output derivations must not reference store paths: '/nix/store/lbiyp0xwwyvz3an2aqg32di94r92frk3-source.drv' references 1 distinct paths, e.g. '/nix/store/7h6icyvqv6lqd0bcx41c8h3615rjcqb2-libiconv-109.100.2'
error: Cannot build '/nix/store/6mwx0pjdpjnxxzcvwkmahjsdk7vypbkk-ncps-0.8.5-go-modules.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/qz3fx7lyyha6mwwcrwl6fifsi54k29j5-ncps-0.8.5-go-modules
error: Cannot build '/nix/store/q202j4sk4sf9fxw3d2kw6zvr65f0avmj-ncps-0.8.5.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/c9di78n2bwh5j7z0lqvshwjmcwsdgan7-ncps-0.8.5
error: Cannot build '/nix/store/6qfgxr1gc5mqc1795mi9j9hs5807vhlw-ncps-dbmate-wrapper-0.8.5.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/m3d76q9hbc4bm9yqk1l1hczznmqbdpd0-ncps-dbmate-wrapper-0.8.5
error: Build failed due to failed dependency
```
