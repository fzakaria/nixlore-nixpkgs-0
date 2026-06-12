From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/treefmt: use wrapper from `pkgs.treefmt`
Date: Fri, 12 Jun 2026 18:11:44 +0000
Message-ID: <530947.c4694007957@nixpkgs.nixlore.dev>
In-Reply-To: <530947@nixpkgs.nixlore.dev>
References: <530947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530947#issuecomment-4694007957
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Q: what was your methodology?

since Treefmt-nix uses a shell wrapper, it was a matter of
```sh
bat `which treefmt`
install -Dm644 /nix/store/path-to-treefmt.toml treefmt-reference.toml
```
and `lib.importTOML` in Nix repl for easier copypasting

sadly, original `(import ./ci).fmt` did not expose the config in any way
