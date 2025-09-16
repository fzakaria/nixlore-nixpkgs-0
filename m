From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wasmtime: add enableShared/enableStatic & shell completions
Date: Tue, 16 Sep 2025 06:51:46 +0000
Message-ID: <440501.c3295959112@nixpkgs.nixlore.dev>
In-Reply-To: <440501@nixpkgs.nixlore.dev>
References: <440501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440501#issuecomment-3295959112
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mmh, https://github.com/NixOS/nixpkgs/pull/440501/commits/69e1e809b8d13fffe6b147cfa2a140f6d25a31b3 broke building `pkgsStatic.wasmtime` (which is necessary if you have a nixos config like `{ boot.binfmt.preferStaticEmulators = true; boot.binfmt.emulatedSystems = ["wasm32-wasi"]; }`.)

I'll see if I have time to figure out why and how to fix that… ([Edit:] It fails at `rm $dev/lib/*.so{,.*}`, which expands to `rm`. (nullglob?).  Could be fixed by just doing `rm -f …` and thus ignoring the absence, but I'm entirely confused why this PR seems to expect it to build `*.so` files for static targets anyway…)
(Apologies, I had added that comment to the wrong pr once.)
