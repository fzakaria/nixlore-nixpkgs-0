From: "dustypomerleau" <dustypomerleau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rimage: init at 0.12.3
Date: Thu, 05 Feb 2026 23:22:23 +0000
Message-ID: <483922.c3856947422@nixpkgs.nixlore.dev>
In-Reply-To: <483922@nixpkgs.nixlore.dev>
References: <483922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483922#issuecomment-3856947422
X-GitHub-Login: dustypomerleau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for the delay—I am not experienced with cross-compiling for x86 on ARM.

The underlying issue was in [libaom](https://aomedia.issues.chromium.org/issues/448994065) and appears to have been [fixed here](https://aomedia.googlesource.com/aom/+/6d2b7f71b98bfa28e372b1f2d85f137280bdb3de%5E%21/), but has not yet been updated in `libavif` (njaard/libavif-rs#122), which is a dependency of `rimage`.

The `oculante` package appears to have worked around this via https://github.com/NixOS/nixpkgs/pull/476565, which I have essentially copied verbatim.

Alternatively, since the package hasn't been merged yet, I can convert this to draft and wait for https://github.com/njaard/libavif-rs/pull/121 to resolve it.

I would prefer to do local testing with an x86 `darwin.linux-builder`, but since I was not able to get that working on `aarch64-darwin`, I instead tested with:

```sh
podman run --rm -it \
--arch=amd64 \
-v "$(pwd):/tmp/nixpkgs" \
-w /tmp/nixpkgs \
--entrypoint bash \
nixos/nix:latest \
-c 'echo "filter-syscalls = false" >>/etc/nix/nix.conf && echo "experimental-features = nix-command flakes" >>/etc/nix/nix.conf && nix build --verbose .#rimage && result/bin/rimage --help'
```

which completes successfully after the patch.

Appreciate the review, @Hythera @qzylinra.
