From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uboot: add parallelization and makeFlags to configurePhase
Date: Fri, 18 Jul 2025 23:29:01 +0000
Message-ID: <425634.c3091245420@nixpkgs.nixlore.dev>
In-Reply-To: <425634@nixpkgs.nixlore.dev>
References: <425634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425634#issuecomment-3091245420
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maxslarsson With the main goal of this being to allow for HOSTCC to be set to a valid value on more platforms (e.g. darwin as the builder), can we instead ensure that `HOSTCC` is set correctly? E.g. we could set `makeFlags` in the uboot derivation to be something like [this](https://github.com/jmbaur/nixpkgs/blob/64f4c4f8a07663461ba66735cc4608e266c4de93/pkgs/misc/arm-trusted-firmware/default.nix#L75). In addition, instead of passing through all `makeFlags` for the `configurePhase`, we could pass just the make argument we know we need for our use case, so it could look like this:

```nix
configurePhase = ''
  # ...
  make -j$NIX_BUILD_CORES HOSTCC=$(CC_FOR_BUILD)
  # ...
''';
```
