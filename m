From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.fileset: Optimise source filters
Date: Wed, 12 Aug 2026 19:04:38 +0000
Message-ID: <549885.c5271456852@nixpkgs.nixlore.dev>
In-Reply-To: <549885@nixpkgs.nixlore.dev>
References: <549885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549885#issuecomment-5271456852
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed a few extra commits to the branch. Let me know if these look good. I can do them in a separate PR if you'd like - just thought I'd include them here for convenience. 

The last commit is especially meaningful - gives me a 1.72% real-time improvement for this bench test.
```nix
let
  lib = import ./lib;
  fs = lib.fileset;
in
fs.toSource {
  root = ./.;
  fileset = fs.unions [
    ./doc
    ./README.md
    (fs.fileFilter (file: file.hasExt "nix") ./pkgs)
  ];
}
```

I hate the way the `inTree` function works and would love to find more improvements to it, but this is a start.
