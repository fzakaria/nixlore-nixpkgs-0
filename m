From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hammerspoon: init at 1.1.0
Date: Sat, 10 Jan 2026 17:51:30 +0000
Message-ID: <477520.c3733286178@nixpkgs.nixlore.dev>
In-Reply-To: <477520@nixpkgs.nixlore.dev>
References: <477520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477520#issuecomment-3733286178
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd also like to get a source build of Hammerspoon working. Have been tinkering on it a little over the last week or two. Unfortunately it's somewhat tough to build even using the official `xcodebuild` tooling (or even from XCode), which I considered a reasonable first step.

The build script I'm using, based on reading through their CI build process:

```bash
#!/usr/bin/env nix
#!nix shell --impure nixpkgs#xcbeautify
#!nix --command bash

main() {
  export DEBUG=1 PATH=./bin:${PATH}

  rm -rf ./build
  xcodebuild \
    build \
    -configuration Debug \
    -workspace Hammerspoon.xcworkspace \
    -scheme Hammerspoon \
    CODE_SIGN_IDENTITY=-
}
main "$@"
```

You'll see I've prefixed my path with `./bin`, which just has a few stubs to work around their `g`-prefixed homebrew utils (I already have the GNU coreutils first on my `PATH`, obviously could use their full nix store paths here if desired).

```
$ tree bin
bin
├── greadlink
└── grm
$ cat bin/greadlink
#!/usr/bin/env bash

readlink "$@"
```

My build script currently fails in `scripts/update_version_build_numbers.sh` because the `Info.plist` file doesn't exist at the point in time that it gets modified here.
