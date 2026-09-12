From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qemu-vm: restore 9p support for darwin; add darwin.linux-builder back to release blocker
Date: Sat, 12 Sep 2026 11:59:46 +0000
Message-ID: <562444.c5645744214@nixpkgs.nixlore.dev>
In-Reply-To: <562444@nixpkgs.nixlore.dev>
References: <562444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562444#issuecomment-5645744214
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp

yes I tried -vz. It's currently broken after gc: https://github.com/NixOS/nixpkgs/pull/557239

There are also kernel lockups that I hit with it (I reported a bug). It will probably take some time for it to mature.

But also: I feel like folks don't know that nixos tests work on MacOS natively, and that's where 9p comes in. It's actually magic and a killer Nix* feature for developers on Darwin (which we have a lot in the industry overall).

@emilazy I appreciate an attempt to nerd snipe me to implement virtiofsd (who knows, maybe it will work😄?) but we need the regression fixed today, not in a distant future. That's what this PR is doing, and for a very cheap price honestly.

I'm happy to add myself to maintainers of the module if folks are fine with it: it's clear that the current team has its priorities elsewhere, so maybe having a Darwin voice on the list could help to catch such changes earlier. Personally I'm very much committed to maintain and improve both builder and nixos tests on Darwin and in general.
