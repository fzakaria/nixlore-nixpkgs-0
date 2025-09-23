From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yubikey-manager: Recent update breaks yubioath-flutter
Date: Tue, 23 Sep 2025 18:41:38 +0000
Message-ID: <442315.c3325145521@nixpkgs.nixlore.dev>
In-Reply-To: <442315@nixpkgs.nixlore.dev>
References: <442315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442315#issuecomment-3325145521
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah so this is what the issue was. I was puzzled as to why my app stopped working..

This is kind of an annoying one to fix without using an overlay because the [yubioath-flutter](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/yu/yubioath-flutter/package.nix#L106) derivation uses `rec` to retrieve it's `passthru.helper`, which is where we would need to override `yubikey-manager`. That means doing a combination of `overrideAttrs` on `yubioath-flutter` and overriding the internal helper with `override` will _not_ work.

For anyone who wants to get it fixed, just grab an older revision of the derivation from Nixpkgs (see: https://github.com/NixOS/nixpkgs/blob/3a75333d2d9e9114e0d8223f8bcd9d3b32c6401f/pkgs/by-name/yu/yubikey-manager/package.nix) and add a `nixpkgs.overlay` for `yubikey-manager`.
