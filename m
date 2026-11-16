From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gst_all_1.*: move to top level
Date: Mon, 16 Nov 2026 16:06:51 +0000
Message-ID: <588864.c6921782316@nixpkgs.nixlore.dev>
In-Reply-To: <588864@nixpkgs.nixlore.dev>
References: <588864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588864#issuecomment-6921782316
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hesiod here is your move gstreamer to toplevel pr

this is currently all in one, it might be better to split it up

the only rebuilds are
```jq
{
  "aarch64-darwin": [
    "nixpkgs-manual"
  ],
  "aarch64-linux": [
    "nixos-install-tools",
    "nixpkgs-manual",
    "tests.nixos-functions.nixos-test"
  ],
  "x86_64-linux": [
    "nixos-install-tools",
    "nixpkgs-manual",
    "tests.nixos-functions.nixos-test"
  ]
}
```
so exactly what's expected for changing something in `nixos/` and `doc/`

after this there also needs to be a change in https://github.com/NixOS/cabal2nix, so the remaining references in `hackage-packages.nix` can be removed

edit: the rebuilds are still just these 3 after rebasing
