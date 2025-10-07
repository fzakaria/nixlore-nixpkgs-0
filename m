From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wasmtime: don't propagate binaries for C API & library
Date: Tue, 07 Oct 2025 20:11:49 +0000
Message-ID: <438391.c3378550849@nixpkgs.nixlore.dev>
In-Reply-To: <438391@nixpkgs.nixlore.dev>
References: <438391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438391#issuecomment-3378550849
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @nekowinston! I hit an issue that was caused by this PR, and wanted to check whether it's intentional or just a bug: `wasmtime` no longer appears on the `PATH` for `nix-shell` or `nix develop`. You can test this by making a flake and putting `wasmtime` in the dev shell, or more simply by just running the following command in the Nixpkgs repo:

```sh
nix-shell --pure -I nixpkgs=$PWD -p wasmtime --run "wasmtime --version"
```

As of 3f405f03201c64c206cb309d3b8d45420d9f74bc and later, that command fails and prints `wasmtime: command not found`, whereas on its parent commits 4a9c6a985644058f4e5789205e73f26e268bf3df and 6c867d22dee9c36a93a1874697da46702fc99059, it succeeds and prints `wasmtime 33.0.0`.

If it was intentional to remove `wasmtime` from the `PATH` for the `wasmtime` package, is there a workaround I can use downstream? Or if not, do you happen to know what the right fix is?
