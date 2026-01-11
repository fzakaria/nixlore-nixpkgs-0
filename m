From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.scspell: enable tests, fix license
Date: Sun, 11 Jan 2026 11:31:13 +0000
Message-ID: <478873.c3734426466@nixpkgs.nixlore.dev>
In-Reply-To: <478873@nixpkgs.nixlore.dev>
References: <478873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478873#issuecomment-3734426466
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can't see why it's important to switch to an experimental version.

`python314Packages.scspell` currently [doesn't build](https://hydra.nixos.org/build/317383048/nixlog/2). This is because 2.3 ships with a `setup.py` that tries to access a property of `ast.Constant` that was removed in Python 3.14 (and deprecated long before). One of the few commits that upstream made since 2.3 replaces `setup.py` with a `pyproject.toml`, which removes the offending property access. Therefore, as upstream already resolved the issue, although they haven't yet released a new version, bumping the `rev` is the most straightforward way to fix the build in nixpkgs.

> Furthermore, version [2.3](https://github.com/myint/scspell/releases/tag/v2.3) is not unstable.

Please see our [versioning guidelines](https://github.com/NixOS/nixpkgs/blob/b4262d9cfe384fd40a13954fda8b0a371601b85e/pkgs/README.md#versioning) on why I put `unstable` in the version string.

> I don't see, why the `rec` has to be removed.

With the changes I made, `rec` is not needed anymore, so I removed it. I was under the impression that this is common practice in nixpkgs.
