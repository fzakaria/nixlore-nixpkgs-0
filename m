From: "c3n21" <c3n21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonarlint-ls: fix wrapper to properly load analyzer plugins
Date: Wed, 26 Nov 2025 08:17:21 +0000
Message-ID: <462269.c3580037059@nixpkgs.nixlore.dev>
In-Reply-To: <462269@nixpkgs.nixlore.dev>
References: <462269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462269#issuecomment-3580037059
X-GitHub-Login: c3n21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
> 
> Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
> 
> Command: `nixpkgs-review pr 462269` Commit: `be4ce2244971a71960f24eed4b914af19a6435cf`
> ### `x86_64-darwin`
> ❌ 1 package failed to build:
> 
> 
> ### `aarch64-darwin`
> ❌ 1 package failed to build:

After rebuilding from `master` with my patch applied I see this

```
error: hash mismatch in fixed-output derivation '/nix/store/9nrsl64naizx8kbmgi2a7i2n01lgwz68-maven-deps-sonarlint-ls-3.25.0.76263.drv':
         specified: sha256-cRDrd2QysN3KCndfdnTn8/hXuJ1xd28GcE8vrd6ILuM=
            got:    sha256-Fk6JPMmzz7YnPWOdWKOXQ8z6bdYuXSgQdWBOaIlpd4A=
error: Cannot build '/nix/store/jc7b7q0kbg8n3gdg0w7l25zxdxjmfgw1-sonarlint-ls-3.25.0.76263.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/vnm6y8z6kyxchxd8scss1psaysydixxn-sonarlint-ls-3.25.0.76263
```

So I guess it's just a matter to update the hash of the deps
