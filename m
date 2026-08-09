From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] top-level: fix package set variants inside NixOS configurations
Date: Sun, 09 Aug 2026 21:03:40 +0000
Message-ID: <550890.c5233833050@nixpkgs.nixlore.dev>
In-Reply-To: <550890@nixpkgs.nixlore.dev>
References: <550890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550890#issuecomment-5233833050
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very interesting, this test was failing in original pr too, and the issue is.... `assert prevStage.libiconv == prevStage.darwin.libiconv`

Reproducer:
```nix
nix-instantiate --eval --strict -E '(import ./. {
  system = "aarch64-darwin";
  config = { lib, pkgs }: { allowUnfree = lib.isAttrs pkgs; };
}).config.allowUnfree'
```

Looks good otherwise, will open pr for this problem too. See ~~#550905~~ #550915
