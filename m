From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapGAppsHook: prepare for structuredAttrs
Date: Mon, 18 May 2026 10:45:52 +0000
Message-ID: <511330.c4476890351@nixpkgs.nixlore.dev>
In-Reply-To: <511330@nixpkgs.nixlore.dev>
References: <511330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511330#issuecomment-4476890351
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed a new version using an associative array - apparently we need a `-g` flag on the declaration to have it persist between function calls (contents verified by inserting some echo statements and seeing the array grow as multiple outputs are processed).

> Making it work for all outputs seems like an improvement regardless, but it's not great that we can't get outputs in order any more… that means there's no way to get the default output?

I'm not sure - it makes sense that the order is lost inside the associative array, but I also don't immediately see a separate variable to keep track of the default. There is some logic in `pkgs/build-support/setup-hooks/multiple-outputs.sh` for selecting the correct name for various outputs, maybe that could be extended for "default output" / lifted to stdenv `setup.sh` to some extent?

Edit: output handling for `__structuredAttrs` was added in https://github.com/NixOS/nixpkgs/pull/175649 - before my time!
