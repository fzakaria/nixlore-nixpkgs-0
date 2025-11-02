From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wheelwizard: init at 2.3.3
Date: Sun, 02 Nov 2025 18:00:25 +0000
Message-ID: <451649.r3408895314@nixpkgs.nixlore.dev>
In-Reply-To: <451649@nixpkgs.nixlore.dev>
References: <451649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451649#pullrequestreview-3408895314
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`$out/bin` contains some dynamic libraries:

```
[nix-shell:~/.cache/nixpkgs-review/pr-451649]$ results/wheelwizard-x86_64-linux/bin/
libAvaloniaNative.dylib  libHarfBuzzSharp.dylib   libHarfBuzzSharp.so      libSkiaSharp.dylib       libSkiaSharp.so          WheelWizard
```

The Linux output should only contain the `.so` libs, not the `.dylib`s (which are darwin specific). Also, they should be moved to `$out/lib`.
