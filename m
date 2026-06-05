From: "WylieYYYY" <WylieYYYY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] firefoxpwa: fix build failure with wrapper
Date: Fri, 05 Jun 2026 10:03:38 +0000
Message-ID: <528311.c4630399771@nixpkgs.nixlore.dev>
In-Reply-To: <528311@nixpkgs.nixlore.dev>
References: <528311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528311#issuecomment-4630399771
X-GitHub-Login: WylieYYYY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hiya @Hythera , thanks for the PR. I see that the push [here](https://github.com/NixOS/nixpkgs/compare/6a0b5b8e9aba3cb241f3f433fc34ef3649a4b52c..f6f036aa3cafd3932be97364b5584da8887fff32) added a `#` in front of the `mkdir`. The following command doesn't build currently. `6686c9eec237d0428df0674e107dd98d40110aea` is the merged commit on master branch. Please check if it is correct or if I have missed something, thanks.

```sh
nix-build --expr 'let nixpkgs = import (builtins.fetchTarball {
                                  url = "https://github.com/NixOS/nixpkgs/archive/6686c9eec237d0428df0674e107dd98d40110aea.tar.gz";
                                  sha256 = "0iic4fwgi2wdibmkm31dbd6w6n9rwnnhpysdfik6hs5w5ydgcyvy";
                                }) { }; in nixpkgs.firefoxpwa'
```
