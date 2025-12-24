From: "kimburgess" <kimburgess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] helix: build tree-sitter grammars from source
Date: Wed, 24 Dec 2025 10:16:45 +0000
Message-ID: <452275.c3689347315@nixpkgs.nixlore.dev>
In-Reply-To: <452275@nixpkgs.nixlore.dev>
References: <452275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452275#issuecomment-3689347315
X-GitHub-Login: kimburgess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The codeberg fetcher looks similar to what's in use elsewhere, including [forgejo itself](https://github.com/NixOS/nixpkgs/blob/f92e02488663e3b290fde1640e53c9ccb010b00b/pkgs/by-name/fo/forgejo/generic.nix#L33-L38). Worth flagging that `fetchFromGitea` is just a [shim over `fetchFromGithub`](https://github.com/NixOS/nixpkgs/blob/f92e02488663e3b290fde1640e53c9ccb010b00b/pkgs/build-support/fetchgitea/default.nix) so there's potential for some confusing error messages. There does however look to be work underway to generalise git provider fetchers under #462034 so this can likely be revisited and cleaned up (e.g. implement under `pkgs/build-support` then import) after that lands.

Re `grammarScope` - can you expand on the reasons for needing that? Each of the [grammars are overridable](https://github.com/aciceri/nixpkgs/blob/2f9b09a0be27778b0d1d90c64493235dee1462ac/pkgs/development/tools/parsing/tree-sitter/default.nix#L72) already, but I'm wondering if there may be some value in lifting that scope to the [top level `tree-sitter-grammars` attr](https://github.com/NixOS/nixpkgs/blob/f92e02488663e3b290fde1640e53c9ccb010b00b/pkgs/top-level/all-packages.nix#L6601C26-L6601C42)?
