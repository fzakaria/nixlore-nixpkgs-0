From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3: splices do not compose correctly
Date: Mon, 11 May 2026 21:39:51 +0000
Message-ID: <476822.c4425404429@nixpkgs.nixlore.dev>
In-Reply-To: <476822@nixpkgs.nixlore.dev>
References: <476822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476822#issuecomment-4425404429
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar suggests that the `python-overridden.pkgs.python` losing the overriding (originally in issue #518916) is also result from this issue.

The reproducers contain no splicing/cross-building configuration, and might inform the inspection of this issue.

Here are two reproducers:

The following Nix expression evaluates to the `python3Packages.requests` package:
```nix
(pkgs.python3.override (previousArgs: {
  packageOverrides =
    lib.composeExtensions
      previousArgs.packaegOverrides or (_: _: { })
      (final: previous: { foo = final.requests; });
})).pkgs.foo
```

But the following complains `error: attribute 'foo' missing`:
```nix
(pkgs.python3.override (previousArgs: {
  packageOverrides =
    lib.composeExtensions
      previousArgs.packaegOverrides or (_: _: { })
      (final: previous: { foo = final.requests; });
})).pkgs.python.pkgs.foo
```

The following repeated overriding evaluates to the `python3Packages.requests` package:
```nix
((pkgs.python3.override (previousArgs: {
  packageOverrides =
    lib.composeExtensions
      previousArgs.packaegOverrides or (_: _: { })
      (final: previous: { foo = final.requests; });
})).override (previousArgs: {
  packageOverrides =
    lib.composeExtensions
      previousArgs.packageOverrides or (_: _: { })
      (final: previous: { bar = final.foo; });
})).pkgs.bar
```

but the following complains `error: attribute 'foo' missing`:
```nix
((pkgs.python3.override (previousArgs: {
  packageOverrides =
    lib.composeExtensions
      previousArgs.packaegOverrides or (_: _: { })
      (final: previous: { foo = final.requests; });
})).pkgs.python3.override (previousArgs: {
  packageOverrides =
    lib.composeExtensions
      previousArgs.packageOverrides or (_: _: { })
      (final: previous: { bar = final.foo; });
})).pkgs.bar
```
