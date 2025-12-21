From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failures: many packages src attribute is a 404
Date: Sun, 21 Dec 2025 11:53:03 +0000
Message-ID: <471645.c3678725751@nixpkgs.nixlore.dev>
In-Reply-To: <471645@nixpkgs.nixlore.dev>
References: <471645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471645#issuecomment-3678725751
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wrote a script that, given a package set (e.g. top level or pythonPackages), iterates through all attributes in that set and runs

```
nix-build --expr 'with import /path/to/local/nixpkgs/checkout {config.allowUnfree = true;}; $PKGNAME.src' --substituters ""
```

then parses the result into either a missing source or a hash mismatch (see #471498).

I hope to clean up and public this script soon so others can run it. Seems like a useful thing to run periodically
