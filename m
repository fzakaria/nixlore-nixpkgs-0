From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf: move to by-name
Date: Thu, 12 Feb 2026 10:50:08 +0000
Message-ID: <487347.c3890139766@nixpkgs.nixlore.dev>
In-Reply-To: <487347@nixpkgs.nixlore.dev>
References: <487347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487347#issuecomment-3890139766
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this broke my overlay of
```nix
final: prev: {
  # don't rebuild librewolf
  librewolf-unwrapped = prev.librewolf-unwrapped.override {
    onnxruntime = prev.onnxruntime;
  };
}
```
because `onnxruntime` for [buildMozillaMach](https://github.com/NixOS/nixpkgs/blob/7ad9e3b90ab61ceba0a153923ac36bff0ff3f68a/pkgs/build-support/build-mozilla-mach/default.nix#L92) isn't an expected argument.
I have an overlay for onnxruntime but would like to avoid unnecessary rebuilds of my browser.
changing it back to an import like
```nix
  # don't re-compile librewolf
  librewolf-unwrapped =
    (import "${inputs.nixos-unstable}/pkgs/by-name/li/librewolf-unwrapped/package.nix" {
      inherit (final)
        stdenv
        lib
        callPackage
        buildMozillaMach
        nixosTests
        ;
    }).override { onnxruntime = prev.onnxruntime; };
```
works, but it's pretty ugly. I know overrides aren't stable, but is there a better way to preserve the buildMozillaMach override args?
