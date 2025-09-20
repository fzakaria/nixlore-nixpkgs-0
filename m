From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `overrideAttrs` on result of `fetchFromGitHub` does not re-add fields
Date: Sat, 20 Sep 2025 02:29:12 +0000
Message-ID: <444503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444503
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discovered with @djacu, using `overrideAttrs` on the derivation returned by `fetchFromGitHub` results in a derivation without the fields added after application of `fetcher` to `fetcherArgs`:

https://github.com/NixOS/nixpkgs/blob/2a84f9e7f718561da131a517af035fd5cd6c10f3/pkgs/build-support/fetchgithub/default.nix#L159-L164

One solution is to have both fetcher implementation accept variable arguments and pass through those which are not explicitly used; this would allow additional customization of the implementation, such as setting `meta` or `env`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/444503
