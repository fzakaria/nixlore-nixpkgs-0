From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdktn-cli: Prune deps before installation
Date: Mon, 02 Nov 2026 14:01:41 +0000
Message-ID: <576669.c6579075014@nixpkgs.nixlore.dev>
In-Reply-To: <576669@nixpkgs.nixlore.dev>
References: <576669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576669#issuecomment-6579075014
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pyrox0 I don't think this approach can work here. https://pnpm.io/10.x/cli/prune says:
```
The prune command does not support recursive execution on a monorepo currently. To only install production-dependencies in a monorepo node_modules folders can be deleted and then re-installed with pnpm install --prod.
```
Since there's a new version out, I raised a new PR, that updates to the new version, removes an obsolete workaround (fixed upstream), fixes the tests for the new version, and prunes the modules following the recommendation for the docs. I recommend closing this PR in favour of that one: https://github.com/NixOS/nixpkgs/pull/582213
```
❯ dix diff /nix/store/z2gk6498wrwgzvwby3cmarparg5d1316-cdktn-cli-0.25.0/ /nix/store/cln1b9117h2x423a5yki5xnc05i2rli7-cdktn-cli-0.25.0
<<< /nix/store/z2gk6498wrwgzvwby3cmarparg5d1316-cdktn-cli-0.25.0
>>> /nix/store/cln1b9117h2x423a5yki5xnc05i2rli7-cdktn-cli-0.25.0

CHANGED (1)
[C.] cdktn-cli -235 MiB

PATHS: 34 -> 34 (+1, -1)
SIZE: 664 MiB -> 428 MiB (-235 MiB)
```
