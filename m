From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Mon, 26 Jan 2026 19:54:25 +0000
Message-ID: <446307.c3801454819@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3801454819
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yep, I'm using the one from commit [675f491](https://github.com/NixOS/nixpkgs/commit/675f4916e2642169f362d67a5f98782a853c9bfd) and saving it as `vendor_crowdsec.nix`

you need to set the package with it:
```nix
services.crowdsec = {
  enable = true;
  package = pkgs.callPackage (import ./vendor_crowdsec.nix) {};
  # ...
}
```
