From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.plover: fix plover_build_utils for GUI plugins
Date: Sat, 13 Jun 2026 16:40:44 +0000
Message-ID: <531389.c4699136631@nixpkgs.nixlore.dev>
In-Reply-To: <531389@nixpkgs.nixlore.dev>
References: <531389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531389#issuecomment-4699136631
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Pandapip1 Could you help test if `plover-combo` is working?

The following should set it up:

```sh
nix shell -L --impure --expr '(
  builtins.getFlake "github:NixOS/nixpkgs/refs/pull/531389/head"
).legacyPackages.${builtins.currentSystem}.python3.withPackages (
  ps: with ps; [ plover plover-combo /** some other plugins */ ]
)' -c plover
```
