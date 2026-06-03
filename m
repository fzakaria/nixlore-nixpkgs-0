From: "rcherrueau" <rcherrueau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aspell: No modes
Date: Wed, 03 Jun 2026 22:49:18 +0000
Message-ID: <476684.c4617352158@nixpkgs.nixlore.dev>
In-Reply-To: <476684@nixpkgs.nixlore.dev>
References: <476684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476684#issuecomment-4617352158
X-GitHub-Login: rcherrueau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LAK132 on my local build, the following `aspell check -t ./my-file.tex` works as expected.

Here is how I build it 
```
$ git clone git@github.com:rcherrueau/nixpkgs.git -b fix-aspellwithdicts-filters --depth 1
$ nix-build -E '
  with import ./nixpkgs {};
  (callPackage ./nixpkgs/pkgs/development/libraries/aspell/aspell-with-dicts.nix {}) (dicts: [ dicts.fr dicts.en ])
'
$ ./result/bin/aspell check -t ./my-file.tex  # shows the tui
```
