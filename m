From: "jf-uu" <jf-uu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: multi-scrobbler
Date: Fri, 14 Aug 2026 12:56:35 +0000
Message-ID: <552618.c5293535533@nixpkgs.nixlore.dev>
In-Reply-To: <552618@nixpkgs.nixlore.dev>
References: <552618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/552618#issuecomment-5293535533
X-GitHub-Login: jf-uu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Missed that PR - agreed probably just best waiting for that. In the meantime I'm using this overlay:
```nix
(final: prev: {
  multi-scrobbler = prev.multi-scrobbler.overrideAttrs (prevAttrs: {
    npmDeps = final.fetchNpmDeps {
      inherit (prevAttrs.npmDeps) src name fetcherVersion;
      hash = "sha256-vtBKgMLnwoM3beu4Ar9lkqRXKfSoS7XL2dxIHdBxfbI=";
    };
  });
})
```
