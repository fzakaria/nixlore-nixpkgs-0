From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.makeScope: allow overriding callPackage
Date: Mon, 23 Mar 2026 16:54:04 +0000
Message-ID: <500752.c4112142675@nixpkgs.nixlore.dev>
In-Reply-To: <500752@nixpkgs.nixlore.dev>
References: <500752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500752#issuecomment-4112142675
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello this PR has made my `makeScope` invocation fail:

```nix
let
  pkgs = import ./. { };
in
pkgs.lib.makeScope pkgs.newScope (final: {
  inherit (final) callPackage newScope;
})
```

Here I am using this invocation in a project of mine: https://github.com/9999years/npingler/blob/570a77e2e7831ec42a84c29e9908b729e2fd91e7/lib/default.nix

I thought this was the 'normal' way to use `makeScope`, but unfortunately the docs are quite light. How should I fix this error?

I see similar patterns around GitHub:

https://github.com/michaelvanstraten/templates/blob/9c8c6389e26c2415c74f65d5348197413a89ea0e/templates/generic/lib/default.nix#L8

It seems like `callPackage = self.newScope { };` is slightly more common, but the docs and tests don't have any relevant examples.
