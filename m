From: "daylinmorgan" <daylinmorgan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nimble: 0.20.1 -> 0.22.1
Date: Wed, 25 Feb 2026 19:50:20 +0000
Message-ID: <494003.c3961635124@nixpkgs.nixlore.dev>
In-Reply-To: <494003@nixpkgs.nixlore.dev>
References: <494003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494003#issuecomment-3961635124
X-GitHub-Login: daylinmorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Several of the minor nits got fixed in this patch but the main issue for `nixos` is still there, that system nim binary discovery and handling is incompatible.

[Based on what I can tell from the source](https://github.com/nim-lang/nimble/issues/1609#issuecomment-3936300565) the issue is that it basically does this with regards to the nim compiler:

1. find a directory (this step fails as is without the patch I shared in the last version bump PR)
2. use the `nim.nimble` file to get the version
3. set that as the "resolved nim" at some path `path/to/nim-dir`
4. set the compiler to use as `path/to/nim-dir/bin/nim` NOT the path from `--nim:<path>` or `findExe("nim")`.

So you already have to go out of your way to make sure it doesn't attempt to download and use it's own version of the `nim` compiler by always using the `--useSystemNim` flag now, but evenso it doesn't actually just use the first binary returned from `findExe("nim")` (i.e. the wrapped compiler in our case).
