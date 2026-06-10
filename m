From: "NiklasGollenstede" <NiklasGollenstede@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `lib.systems.equals` may be partially broken
Date: Wed, 10 Jun 2026 17:16:17 +0000
Message-ID: <530431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530431
X-GitHub-Login: NiklasGollenstede
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Problem: I think `lib.systems.equals` may actually not always do what it implies to, and neither what it says in its documentation.

I recently saw that `lib.systems.equals` was a thing and today replaced a `<some-string> == config.nixpkgs.hostPlatform.system` comparison with `lib.systems.equals (lib.systems.elaborate <some-string>) config.nixpkgs.hostPlatform` -- and the comparison returned `false` when it should have been `true`.
The `<some-string>` here is `x86_64-linux`, and `config.nixpkgs.hostPlatform` has been set to the same value. So that comparison intuitively should be `true`.

And indeed doing a simple test for this works:

    $ nix-instantiate --eval --expr '((import ./lib).systems.elaborate "x86_64-linux")._withoutFunctions.parsed.abi.assertions'
    true

Before I tried that, though, I looked at the elaborated result and the comment of `lib.systems.equals`. I suspect this is a problem:

    $ nix-instantiate --eval --expr 'let lib = import ./lib; in lib.systems.equals (lib.systems.elaborate "x86_64-linux") (lib.systems.elaborate "x86_64-linux")'
    [ { assertion = <LAMBDA>; message = "..."; } { assertion = <LAMBDA>; message = "..."; } ]

I guess in the one-liner test, at some nesting level, the objects are identity-equal, where in my more complex comparison, they are not?

I guess this is somewhat related to the considerations in https://github.com/NixOS/nixpkgs/issues/421579. The last commit touching this logic was cadca751c4739536db36adccbeaf7fc7fa9775a2 / https://github.com/NixOS/nixpkgs/pull/513844 (though I don't think that really affected this).
Pinging cuz you seem involved: @llakala, @xokdvium

---
GitHub: https://github.com/NixOS/nixpkgs/issues/530431
