From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.options: add `mkEnabledOption`
Date: Tue, 18 Aug 2026 15:44:25 +0000
Message-ID: <553735.r4962981648@nixpkgs.nixlore.dev>
In-Reply-To: <553735@nixpkgs.nixlore.dev>
References: <553735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553735#pullrequestreview-4962981648
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I don't think we should "build on" the mistake that was `mkEnableOption`.

Doing the right thing should be easy, and doing the wrong thing should be hard.
`mkEnableOption` makes the right thing hard:

```nix
mkEnableOption "foo" // {
  description = ''
    Enable the foo feature. It is recommended but not required to also enable the bar feature when using this, because the Nix store does not allow the simplified plugin installation flow. Bar helps with that.

    See the [upstream documentation](...) for best practices.
  '';
}
```

How is that better than `mkOption`? It is worse!
Not to mention the needless example value bloat.

Users should just use `mkOption`. It's straightforward, leads to better docs, and shor[t](https://wiki.haskell.org/Fairbairn_threshold)ens the learning curve.
