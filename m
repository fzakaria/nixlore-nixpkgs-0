From: "sybereal" <sybereal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vimPlugins.nvim-spectre
Date: Tue, 09 Dec 2025 14:08:08 +0000
Message-ID: <464899.c3632452753@nixpkgs.nixlore.dev>
In-Reply-To: <464899@nixpkgs.nixlore.dev>
References: <464899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464899#issuecomment-3632452753
X-GitHub-Login: sybereal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch. I think the docs for [`build.rustflags`](https://doc.rust-lang.org/cargo/reference/config.html#buildrustflags) confirm this:

> There are four mutually exclusive sources of extra flags. They are checked in order, with the first one being used:
>
> 1. `CARGO_ENCODED_RUSTFLAGS` environment variable.
> 2. `RUSTFLAGS` environment variable.
> 3. All matching `target.<triple>.rustflags` and `target.<cfg>.rustflags` config entries joined together.
> 4. `build.rustflags` config value.

I didn't consider that `RUSTFLAGS=''` would override the flags set in `.cargo/config.toml`. I guess I blindly assumed that it would just get combined with the flags from the config file. But it seems that combination only happens for target-specific flags.

To me, this sounds like Nixpkgs behavior here breaks any sort of custom compiler flag config embedded in source repos. It's just that before the PR responsible for the issue to surface, only Darwin debug builds were affected, which is presumably enough of an edge case that nobody discovered the issue before, or didn't manage to make that connection.

The linked PR does fix this by restoring the previous behavior, but I feel like it'd be preferable to find a long-term solution for Nixpkgs to inject flags in a generic fashion without overriding derivation-specific or source code–level config.
