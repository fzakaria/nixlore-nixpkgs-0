From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.makeScope: allow overriding callPackage
Date: Mon, 23 Mar 2026 17:02:16 +0000
Message-ID: <500752.c4112198489@nixpkgs.nixlore.dev>
In-Reply-To: <500752@nixpkgs.nixlore.dev>
References: <500752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500752#issuecomment-4112198489
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`callPackage` and `newScope` are automatically added to the resulting attrset
you don't need to inherit it
to shorten `final.callPackage` to `callPackage` you can do what https://github.com/michaelvanstraten/templates/blob/9c8c6389e26c2415c74f65d5348197413a89ea0e/templates/generic/lib/default.nix#L8 is doing and inherit it in a `let in` block

tldr
```nix
let
  pkgs = import ./. { };
in
pkgs.lib.makeScope pkgs.newScope (final: {
})
```
