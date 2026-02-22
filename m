From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `helix` on `staging` branch
Date: Sun, 22 Feb 2026 15:18:19 +0000
Message-ID: <493016.c3941182704@nixpkgs.nixlore.dev>
In-Reply-To: <493016@nixpkgs.nixlore.dev>
References: <493016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493016#issuecomment-3941182704
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently #442281 now makes grammar expose the `tree-sitter.json` file, the PR correctly disabled this behavior for grammars that don't have this json file using `excludeBrokenTreeSitterJson = true` in the [grammar-sources.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix) file but didn't consider that `helix` overrides the grammars versions with the exact versions provided in the upstream lockfile (I've introduced this change very recently) 

The version of this grammar (and maybe also others?) overridden for Helix didn't have the `tree-sitter.json` file so now it fails. I believe the correct place where to address this is [here](https://github.com/NixOS/nixpkgs/blob/599d0c1f438bcc12ab1519e446aef2e33f279612/pkgs/by-name/he/helix/package.nix#L14). Later today or tomorrow I can work on this, if anyone else want to do that please do, I'll happily review it.

cc @teto @jfly
