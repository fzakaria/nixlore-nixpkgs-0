From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtbase: move qmodule.pri to $dev too
Date: Sun, 18 Jan 2026 21:51:37 +0000
Message-ID: <481338.c3765784886@nixpkgs.nixlore.dev>
In-Reply-To: <481338@nixpkgs.nixlore.dev>
References: <481338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481338#issuecomment-3765784886
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it break qmake?

`qt6.qmake` is only a setup hook mostly based upon `qt6.qtbase`, and `qt6.qtbase` builds fine with this PR (merged upon branch `master`), and I also verified that:

```
nix why-depends --all --precise -f. pkgsCross.armv7l-hf-multiplatform.{qt6.qtbase,buildPackages.pkg-config.out}
```

Shows there is no dependence.
