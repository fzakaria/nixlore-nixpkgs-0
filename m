From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: 144.0 crashes on page load in `nsPNGEncoder::ConvertHostARGBRow` when favicons are enabled when official Homebrew builds unaffected on macOS 26 aarch64-darwin
Date: Fri, 24 Oct 2025 22:57:15 +0000
Message-ID: <453372.c3445164371@nixpkgs.nixlore.dev>
In-Reply-To: <453372@nixpkgs.nixlore.dev>
References: <453372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453372#issuecomment-3445164371
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One other development technique you may benefit from is:

```
nix --extra-experimental-features 'nix-command flakes' develop .#firefox-unwrapped
```

This should give you a `bash` session with all development dependencies pre-configured exactly like they were used to build `firefox-unwrapped`. Then you can simulate Nix build procedure like:

```
$ cd $(mktemp -d)
$ runPhase unpackPhase
$ runPhase patchPhase
$ runPhase configurePhase
$ runPhase buildPhase
$ runPhase installPhase
$ runPhase fixupPhase
$ runPhase distPhase
```

You can check the complete build routine with `type genericBuild` to see which phases are available. You can then e.g. patch code over and over and repeat phases like `buildPhase` etc. to iterate (otherwise, Nix builds are hermetic and don't allow to intrude, making it hard to try things out while debugging).
