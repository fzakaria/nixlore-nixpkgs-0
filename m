From: "dywedir" <dywedir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skim: 5.4.0 -> 5.7.3
Date: Wed, 07 Oct 2026 15:26:00 +0000
Message-ID: <569909.rc4208699359@nixpkgs.nixlore.dev>
In-Reply-To: <569909.patch.a82c275b6bf5@nixpkgs.nixlore.dev>
References: <569909@nixpkgs.nixlore.dev> <569909.patch.a82c275b6bf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569909#discussion_r4208699359
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skim/package.nix b/pkgs/by-name/sk/skim/package.nix

```suggestion
    cargo nextest run --release --offline --lib --bins --examples --tests --profile ci
```

Upstream runs these Zellij e2e tests with `--profile ci` (`retries = 9`) because they're racy; the default profile only has `retries = 2`. Two tests already needed a retry in my local build, so this will likely flake on Hydra.
