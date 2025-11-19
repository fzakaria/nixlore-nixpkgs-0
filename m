From: "simonzkl" <simonzkl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert: openssl: use --cross-compile-prefix to skip strerror tests
Date: Wed, 19 Nov 2025 19:44:52 +0000
Message-ID: <463254.c3554356468@nixpkgs.nixlore.dev>
In-Reply-To: <463254@nixpkgs.nixlore.dev>
References: <463254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463254#issuecomment-3554356468
X-GitHub-Login: simonzkl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried using `remove-references-to` but it failed with an unhelpful error somewhere inside`remove-references-to` itself.

```
postInstall =
# ...
''
  set -x
  remove-references-to -t ${stdenv.cc} $out/lib/*.{so,dylib,dll,a}
''
```

```
openssl-aarch64-unknown-linux-gnu> +++++ remove-references-to -t /nix/store/qm65c30im1v1kq3izk06y050w65rdgwk-aarch64-unknown-linux-gnu-gcc-wrapper-14.3.0 /nix/store/907wgxzha4i6jxx2gjddmagsb78nq43k-openssl-aarch64-unknown-linux-gnu-3.6.0/lib/libcrypto.so /nix/store/907wgxzha4i6jxx2gjddmagsb78nq43k-openssl-aarch64-unknown-linux-gnu-3.6.0/lib/libssl.so
openssl-aarch64-unknown-linux-gnu> sed: no input files
```

I'm gonna call it a day, so I would propose to continue with this revert for now, and maybe revisit it later. Thanks for the review!
