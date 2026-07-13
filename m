From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.minify-html (aarch64-darwin)
Date: Mon, 13 Jul 2026 14:16:05 +0000
Message-ID: <541257.c4958915362@nixpkgs.nixlore.dev>
In-Reply-To: <541257@nixpkgs.nixlore.dev>
References: <541257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541257#issuecomment-4958915362
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like this broke maturin 1.12.6 -> 1.13.3 bump (030523c9b86d). Verified by building the previous commit and it working.

Python extensions on macOS needs the `-undefined dynamic_lookup` to resolve the `_Py` symbols at load time, but as you can see in your error message it's not there. Looking at the maturin changelogs for the flag I found https://github.com/PyO3/maturin/pull/3083 which changed maturin from always passing the flags on the cargo command line to only adding them via CARGO_ENCODED_RUSTFLAGS if they're not already there.

The maturin check finds it in [minify-html-python/.cargo/config.toml](https://github.com/wilsonzlin/minify-html/blob/master/minify-html-python/.cargo/config.toml) via the manifest dir so thinks there's nothing to add because cargo will already add it, but cargo won't find it since it only looks for configs in the current dir and ancestors (the config is in a subdir of the sdist root) so the flag is never added.

This can be fixed by just removing `.cargo` in postPatch so that maturin will just add the flags. It should probably be reported upstream in maturin so they can make more robust flag handling but this fixes the build.
