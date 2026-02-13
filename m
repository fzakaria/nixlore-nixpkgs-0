From: "LogicalOverflow" <LogicalOverflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cardinal: fails to restore its patch (plugins)
Date: Fri, 13 Feb 2026 14:43:19 +0000
Message-ID: <489794.c3897593436@nixpkgs.nixlore.dev>
In-Reply-To: <489794@nixpkgs.nixlore.dev>
References: <489794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489794#issuecomment-3897593436
X-GitHub-Login: LogicalOverflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone only watching this issue, for me this was fixed in https://github.com/DISTRHO/Cardinal/pull/871. Patching Cardinal with that makes it work again:

```
(pkgs.cardinal.overrideAttrs (old: {
  patches = (old.patches or []) ++ [
    (pkgs.fetchpatch {
      url = "https://github.com/DISTRHO/Cardinal/pull/871.patch";
      hash = "sha256-5e+4m2Z8vWK+pbveDYs/YNDvLiCda1A4xDOG9/RBzGI=";
    })
  ];
}))
```
