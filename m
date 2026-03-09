From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rWrapper: makeWrapper too slow for many packages
Date: Mon, 09 Mar 2026 03:30:26 +0000
Message-ID: <497990.c4020866017@nixpkgs.nixlore.dev>
In-Reply-To: <497990@nixpkgs.nixlore.dev>
References: <497990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497990#issuecomment-4020866017
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to disproportionately affect macos, e.g., on my nixos machine using your package list:
```
; time ./result/bin/R --version > /dev/null
1.63user 0.01system 0:01.64elapsed 99%CPU (0avgtext+0avgdata 11816maxresident)k
0inputs+0outputs (0major+7659minor)pagefaults 0swaps
```
and on my mac:
```
% time ./result/bin/R --version > /dev/null
./result/bin/R --version > /dev/null  14.78s user 0.05s system 97% cpu 15.180 total
```

> Disclaimer: AI assisted me in writing the above nix config. It looks sensible to me, and works, but I'm not sure if this is the appropriate way to override makeWrapper.

I'd just:
```
rWrapper.override {packages = ...; makeWrapper = pkgs.makeBinaryWrapper;}
```
