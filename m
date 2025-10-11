From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/90] various: replace `types.str` -> `types.path`
Date: Sat, 11 Oct 2025 17:51:23 +0000
Message-ID: <450933.c3393544003@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933#issuecomment-3393544003
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this may not be a problem TODAY when you do `toString x`. But if somebody changes this on a refactor to `"${x}"`, you get the copy behavior

Wouldn't this happen with `types.str` as well, unless you discard context somewhere else?

> There's `types.pathWith` for the use-case you're describing.

It doesn't really fit, because if you set `inStore = false` then it will disallow anything in the store no matter whether the provided value is a nix path or a string. That is probably fine for most of the `dataDir` options, but it is quite handy to be able to create a dummy password files in nixos tests.

It would be nice if there was some type disallowing nix paths but still allowing you to provide files from the nix store through a string with context or some extra "I know what I'm doing" filter. I recognize that `types.path` might make it easier for unsuspecting users to copy files to the nix store.
