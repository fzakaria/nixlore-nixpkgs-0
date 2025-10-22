From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add support for `NIX_LOCALE_ARCHIVE` (similar to `NIX_SSL_CERT_FILE`)
Date: Wed, 22 Oct 2025 19:30:16 +0000
Message-ID: <454653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454653
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be really great for nix / flake environments used by non nixos users.

If I `export "LOCALE_ARCHIVE=${pkgs.glibcLocales}/lib/locale/locale-archive"` so that  it is part of my nix environment, it fixes the nix program I expose via this environment. However, it might breaks system programs my users runs within the environment.

This is where `NIX_SSL_CERT_FILE` shines: it only targets nix openssl based program. Systems program won't be affected by this environment variable.

Would it be possible to patch the libc libraries in a similar way to libopenssl is (see https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/openssl/3.0/nix-ssl-cert-file.patch) so that  a nix specific `NIX_LOCALE_ARCHIVE` is supported in addition to `LOCALE_ARCHIVE` ?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/454653
