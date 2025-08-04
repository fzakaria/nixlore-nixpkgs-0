From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] setuptools-git-versioning: fix package version
Date: Mon, 04 Aug 2025 10:52:02 +0000
Message-ID: <430881.c3150100293@nixpkgs.nixlore.dev>
In-Reply-To: <430881@nixpkgs.nixlore.dev>
References: <430881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430881#issuecomment-3150100293
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please, try to build your packages before submitting PRs.

You can do it by `cd`-ing into the root of the repository and running either
```
nix-build -A `python3Packages.setuptools-git-versioning
```
or if you wanna use the flakes API:
```
nix build .#python3Packages.setuptools-git-versioning
```

If you try to build it, you'll see that it fails.
It is because we have removed the previous behavior where if you don't specify `pyproject = true` you'll automatically use the old `format = "setuptools"` functionality.

Currently, you have to manually add `format = "setuptools"` to use the legacy setuptools hook.
