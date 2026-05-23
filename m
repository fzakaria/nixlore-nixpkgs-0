From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Awesome
Date: Sat, 23 May 2026 14:51:48 +0000
Message-ID: <523345.c4525722487@nixpkgs.nixlore.dev>
In-Reply-To: <523345@nixpkgs.nixlore.dev>
References: <523345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523345#issuecomment-4525722487
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been trying to bisect this, but the failure seems to originate from the staging branches (00e16e88fac47cb8da7d0ba82fdc6f3e169c3354 specifically) which are really annoying to bisect since there are a lot of build failures and/or uncached packages.

bisect log
```text
# broken: [657e2fa0760e27167cdacb1ec5d84782be312013] staging-nixos merge for 2026-05-21 (#522532)
# fine: [afed192e02427247d98188fb0f47db54161057f3] luaPackages: update on 2026-05-15 (#520546)
git bisect start '--no-checkout' '--term-old=fine' '--term-new=broken' '--first-parent' '657e2fa0760e' 'afed192e0242'
# fine: [5d65b8e898789aa87a54216aad281830a5f34b56] aks-mcp-server: 0.0.17 -> 0.0.18 (#521468)
git bisect fine 5d65b8e898789aa87a54216aad281830a5f34b56
# fine: [1b446736be742ba2031bfcfa7d60f648bfa881c4] autobrr: 1.78.0 -> 1.79.0 (#521805)
git bisect fine 1b446736be742ba2031bfcfa7d60f648bfa881c4
# broken: [22dcc7e4821c231607aacd682b035f29fabc2f8f] ppsspp: 1.20.3 -> 1.20.4 (#520915)
git bisect broken 22dcc7e4821c231607aacd682b035f29fabc2f8f
# fine: [ef86c70442e5cd8f13f62ce92e2be432670386af] rust.lib: restore required trailing \ (#519017)
git bisect fine ef86c70442e5cd8f13f62ce92e2be432670386af
# fine: [b54b04e35b94aa2ebb97852f49d367b3c1804898] mistral-vibe: 2.10.0 -> 2.10.1 (#522202)
git bisect fine b54b04e35b94aa2ebb97852f49d367b3c1804898
# broken: [e807f660df70bbd770aac0704ce12cfdec74a7ef] python3Packages.nvidia-cutlass: init at 4.2.0 (#519579)
git bisect broken e807f660df70bbd770aac0704ce12cfdec74a7ef
# fine: [dbcb9c8e047f4841d37b70730420746adf92c800] python3Packages.manifestoo-core: 1.15.1 -> 1.15.2 (#514898)
git bisect fine dbcb9c8e047f4841d37b70730420746adf92c800
# fine: [e0fb27bfd06bfd3b099a02f4ed3862d6d668abb7] python3Packages.mysql-connector: 9.6.0 -> 9.7.0 (#515362)
git bisect fine e0fb27bfd06bfd3b099a02f4ed3862d6d668abb7
# broken: [59e8ab5987672a133b0abc1b9c01a615996f1d96] pyhanko-cli: 0.3.1 -> 0.4.0 (#518739)
git bisect broken 59e8ab5987672a133b0abc1b9c01a615996f1d96
# broken: [00e16e88fac47cb8da7d0ba82fdc6f3e169c3354] staging-next 2026-05-08 (#517946)
git bisect broken 00e16e88fac47cb8da7d0ba82fdc6f3e169c3354
# first broken commit: [00e16e88fac47cb8da7d0ba82fdc6f3e169c3354] staging-next 2026-05-08 (#517946)
```
Given the outdoors (and indoors tbh) temperatures I'll put off any further bisecting.
