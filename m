From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixVersions.stable: nix_2_28 -> nix_2_31
Date: Wed, 24 Dec 2025 20:54:14 +0000
Message-ID: <440681.c3690485947@nixpkgs.nixlore.dev>
In-Reply-To: <440681@nixpkgs.nixlore.dev>
References: <440681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440681#issuecomment-3690485947
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Presumably something like this should work. There's 2 layers of overrides here, one is the overlay and the other is the overrideScope.

```nix
nixpkgs.overlays = [
  (_: prevPkgs: { nix = prevPkgs.nixVersions.stable.overrideScope (final: prev: { nix-store = prev.nix-store.override { withAWS = false; }; } }))
];
```
