From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell: Split GHC and Haskell libs into separate outputs
Date: Tue, 31 Mar 2026 11:08:19 +0000
Message-ID: <501668.c4161830550@nixpkgs.nixlore.dev>
In-Reply-To: <501668@nixpkgs.nixlore.dev>
References: <501668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501668#issuecomment-4161830550
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have build hlint with enableSharedExecutables and the closure size went down from 4.28 GiB to 3.08 GiB. This is still very large since it depends on the compiler package which ways in at around 2.94 GiB (including ghc-doc). I would like to split this package as well.

After splitting GHC, the hlint package is now around 400 MiB with all its dependencies:
```console
$ nix path-info --recursive --closure-size --size hlint/ | sort -nk2
...
/nix/store/ygbg6fal3jlikfvll8xmdzq34jfgmjh7-hlint-3.10                             	   3643760	 416296776
/nix/store/xp8g8298vbm4k9ipj14xf1r4rh899hr4-ncurses-6.5                            	   3799856	  36628904
/nix/store/3f0hp921ncxr249f5lmspc8silkqr8f7-elfutils-0.194                         	   4161208	  65671288
/nix/store/xn4aiwqyxqs19pixnzs4j9c749y8prwd-aeson-2.2.3.0                          	   5000424	 301793912
/nix/store/yzamjfh3nk1h8b8awxmhw9g3fw5iw7j4-vector-0.13.2.0                        	   6310624	 284560080
/nix/store/6vqyk3s5h1w3brjzyx4zga7539wjd2z4-yaml-0.11.11.2-bin                     	   6751256	  73560304
/nix/store/j1wa34bbz07lwhgqdzwnj2nr2w4pl7zr-openssl-3.6.1                          	   9283040	  42112088
/nix/store/alrbhz7im0w0jdwcfdgcfk7pxhkl1fzj-gcc-14.3.0-lib                         	   9982176	  43013072
/nix/store/km4g87jxsqxvcq344ncyb8h1i6f3cqxh-glibc-2.40-218                         	  30180096	  32829048
/nix/store/a4w74vgf2qgkyx2lfqvhjck0pmghmkbl-ghc-lib-parser-9.12.2.20250421         	  85413240	 356661096
/nix/store/3msl16z9f9amwp22xirz0h87qvy68x94-ghc-9.10.3-lib                         	 200638952	 271247856
```
As you can see, the majority of this is ghc-lib, followed by the ghc-lib-parser library (a single .so of 82 MiB) and glibc.
