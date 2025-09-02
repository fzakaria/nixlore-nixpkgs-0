From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: build with --enable-default-pie configure option
Date: Tue, 02 Sep 2025 21:16:38 +0000
Message-ID: <439314.c3246814721@nixpkgs.nixlore.dev>
In-Reply-To: <439314@nixpkgs.nixlore.dev>
References: <439314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439314#issuecomment-3246814721
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We have a few instances of `hardeningDisable = [ "pie" ];` in the tree. Have you tested those? If they’re no longer necessary, it would be good to remove them beforehand. If they are necessary, then we either need to migrate them to another scheme or make the `hardeningDisable` set the appropriate flag to disable it.

The packages I could identify that set `hardeningDisable = [ "pie" ]` build on this branch, despite that being a no-op. End result bin comparison:

https://gist.github.com/LunNova/00645ba8a7890a5b59b7519611847adc

Skipped `codd` because it doesn't build in master, didn't build all the different kernel packages to save time.
