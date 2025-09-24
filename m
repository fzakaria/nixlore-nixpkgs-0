From: "bpeetz" <bpeetz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: manim-slides: presentation not working
Date: Wed, 24 Sep 2025 20:38:08 +0000
Message-ID: <440756.c3330633063@nixpkgs.nixlore.dev>
In-Reply-To: <440756@nixpkgs.nixlore.dev>
References: <440756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440756#issuecomment-3330633063
X-GitHub-Login: bpeetz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm very sorry, but I can't reproduce this on the latest `nixos-unstable` or `master` (`554be6495561ff07b6c724047bdd7e0716aa7b46` or `fc11cb1a0136221a42db5a7911d5851401b160fd`). 

I used the following commands (note the `NIX_PATH=` and the `-I nixpkgs=./.`, so that `nix-shell` actually uses the checkout in the current directory and not the `nixpkgs` from your channels)
```
git switch nixos-unstable
git pull
NIX_PATH= nix-shell -I nixpkgs=./. -p 'manim-slides' --impure
manim-slides render example.py
```
