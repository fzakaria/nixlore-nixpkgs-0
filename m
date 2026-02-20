From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antora: 3.1.9 -> 3.1.14
Date: Fri, 20 Feb 2026 12:48:27 +0000
Message-ID: <492047.r3831869252@nixpkgs.nixlore.dev>
In-Reply-To: <492047@nixpkgs.nixlore.dev>
References: <492047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492047#pullrequestreview-3831869252
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> https://gitlab.com/antora/antora/-/releases/v3.1.14

For reference, this returns 404 for me. There are also `v3.2.0-alpha.*` tags, but I am fine with tracking the latest non-alpha release.

> Version 3.1.14 adds a lint step (`@biomejs/biome`) to the build process via `npx -y`, which attempts to download the linter at build time. Since this is not possible in the nix sandbox, the `postbuild` script is patched out alongside the existing mocha test patch.

LGTM. I tested this with:

```console
nix build \
  github:NixOS/nixpkgs?ref=pull/492047/merge#antora{,-{ui-default,lunr-extension}}
```

Although the `antora` test throws various warnings, they might be caused by upstream and we can probably ignore them until they are elevated to errors.

Reviewed-by: trueNAHO <trueNAHO@users.noreply.github.com>
