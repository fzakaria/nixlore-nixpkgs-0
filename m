From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libchewing: 0.10.3 -> 0.12.0
Date: Thu, 28 May 2026 11:28:05 +0000
Message-ID: <522113.r4380525228@nixpkgs.nixlore.dev>
In-Reply-To: <522113@nixpkgs.nixlore.dev>
References: <522113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522113#pullrequestreview-4380525228
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested fcitx5-chewing installed and configured via Home Manager on my x86_64-linux NixOS machine with GNOME (Wayland) desktop environment. The Chewing input method works as usual.

The updated libchewing is inserted as Nixpkgs overlay called with my system's `callPackage` like:

```nix
final: previous: {
  libchewing  = final.callPackage inputs.nixpkgs-libchewing.legacyPackages.${system}.libchewing.override { };
}
```

`github:NixOS/nixpkgs/refs/pull/522113/head#libchewing.src` and `github:NixOS/nixpkgs/refs/pull/522113/head#libchewing.cargoDeps.vendorStaging` reproducibility tested with `nix build --rebuild`.

Reviewed-by: ShamrockLee <ShamrockLee@users.noreply.github.com>
