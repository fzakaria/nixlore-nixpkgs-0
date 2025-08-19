From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mypy: 1.15.0 -> 1.17.1
Date: Tue, 19 Aug 2025 20:15:03 +0000
Message-ID: <434240.c3202088515@nixpkgs.nixlore.dev>
In-Reply-To: <434240@nixpkgs.nixlore.dev>
References: <434240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434240#issuecomment-3202088515
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 6f6f2f358a08fa29b231b2307829018a8b14fe34 `python3Packages.mypy: 1.15.0 -> 1.17.1` broke `python3Packages.charset-normalizer` in `staging` as:

```
$ nix build --no-link --impure --expr 'with import ./. { overlays = [(final: prev: { libarchive = prev.libarchive.overrideAttrs { doCheck = false; }; })];}; python3Packages.charset-normalizer' -L
...
python3.13-charset-normalizer> ModuleNotFoundError: No module named 'pathspec'
python3.13-charset-normalizer>
python3.13-charset-normalizer> ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel
```
