From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.fugit2-nvim: add gpgme as runtimeDeps
Date: Fri, 05 Jun 2026 20:53:43 +0000
Message-ID: <528513.r4439620167@nixpkgs.nixlore.dev>
In-Reply-To: <528513@nixpkgs.nixlore.dev>
References: <528513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528513#pullrequestreview-4439620167
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

issue: after looking at [the futgit2 FFI code](https://github.com/SuperBo/fugit2.nvim/blob/d6513bfc443470a85426ab366be591aadd444053/lua/fugit2/core/gpgme.lua#L5):

```lua
local gpgme_library_path = "gpgme"
```

... adding `gpgme` to the `runtimeDeps` won't be enough to fix #527382.
This will require a `postPatch` with something like this:

```bash
substituteInPlace lua/fugit2/core/gpgme.lua \
  --replace-fail \
  'local gpgme_library_path = "gpgme"' \
  'local gpgme_library_path = "${lib.getLib gpgme}/lib/libgpgme${stdenv.hostPlatform.extensions.sharedLibrary}"'
```

This means that `gpgme` isn't an optional dependency.
