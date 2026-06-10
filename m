From: "joaquingatica" <joaquingatica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gulp-cli: init at 3.1.0
Date: Wed, 10 Jun 2026 16:39:26 +0000
Message-ID: <528117.c4672307221@nixpkgs.nixlore.dev>
In-Reply-To: <528117@nixpkgs.nixlore.dev>
References: <528117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528117#issuecomment-4672307221
X-GitHub-Login: joaquingatica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GraysonTinker I pushed an updated version were the `package.json` is patched in a separate derivation with `jq` in its `nativeBuildInputs`, and then just copy that patched file in the `postPatch` stage. Hopefully that should solve the missing `jq` error in linux builds.

And to answer your question:

> Does this work locally? What OS are you on?

It does work locally. I'm on macOS 26.5.1. I just checked and I have `jq` installed outside of my nix-darwin config. I'm not sure if I manually installed it as some point, or if now macOS bundles `jq`. But it being available system-wide seems to explain why it built successfully for me.

Additionally, I just added two package `passthru.tests` to check for version and a simple check for the correct output in runtime of the built package.

Hope it helps and thanks again!
