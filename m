From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] buildEnv: support fixed-point arguments
Date: Wed, 08 Oct 2025 07:17:26 +0000
Message-ID: <432957.c3380082959@nixpkgs.nixlore.dev>
In-Reply-To: <432957@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957#issuecomment-3380082959
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built `nixpkgs-manual` locally with the following command:
```bash
nix build --no-link --print-out-paths -L --impure --expr "
  (import $(nix eval --raw .?ref=origin/nixos-unstable#path) { }).callPackage
    (import ./. { }).nixpkgs-manual.override
    { }
"
```
