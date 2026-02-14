From: "mhdask" <mhdask@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] balatro-mod-manager: init at 0.4.0
Date: Sat, 14 Feb 2026 20:53:02 +0000
Message-ID: <488158.c3902504991@nixpkgs.nixlore.dev>
In-Reply-To: <488158@nixpkgs.nixlore.dev>
References: <488158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488158#issuecomment-3902504991
X-GitHub-Login: mhdask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Build failure.
> 
> `install: omitting directory 'node_modules'` during the nodeModules build.

Ah, i learned something about cleaning nix store for rebuilds - It had "cached" my node_modules built, so i got no errors.

I changed the `install` command back to using `cp -r` as `install` does not support source being a directory
After cleaning my nix store, i could reproduce the error, and fix it! :D
I also added an additional test to the skip list, as it has some dependencies to the local environment
It should be noted that the test some times passes, and i think it might have something to do with order / parallelism of tests being run - I am unsure if skipping or using `--test-threads=1` is the best option
