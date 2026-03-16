From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsCross.wasi32.buildPackages.rustc: fix build
Date: Mon, 16 Mar 2026 20:58:58 +0000
Message-ID: <463720.c4070559796@nixpkgs.nixlore.dev>
In-Reply-To: <463720@nixpkgs.nixlore.dev>
References: <463720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463720#issuecomment-4070559796
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How can this PR trigger rebuilds if it only fixes a broken package? How and why would Firefox depend on broken WASI Rust?

@PerchunPak Because we have changed `wasilibc`, which firefox depends on.

> And BTW, `pkgsCross.wasi32.rustc` still throws an error, it probably should be fixed?

I think that is intended? I don't think you can run rustc in WASM, i.e., that package would be to compile rustc to be able to run in `wasm32-wasi`, vs `pkgsCross.wasi32.buildPackages.rustc` which is a compiler that targets `wasm32-wasi` but runs on the host system (e.g., `x86_64-linux`).
