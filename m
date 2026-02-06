From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode: 1.1.47 -> 1.1.53
Date: Fri, 06 Feb 2026 15:06:52 +0000
Message-ID: <487573.c3860962563@nixpkgs.nixlore.dev>
In-Reply-To: <487573@nixpkgs.nixlore.dev>
References: <487573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487573#issuecomment-3860962563
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, for the update. This, update seems to break `opencode-desktop`. Could update the `opencode-desktop` package as well?

```
error: hash mismatch in fixed-output derivation '/nix/store/l1kxmn11gfw6andzxfvl4djmghn4ci6f-opencode-desktop-1.1.53-vendor-staging.drv':
         specified: sha256-bLM/ZcUaaswFrg+WogY81HnTn5do/7tu+JA/+tJNmMw=
            got:    sha256-zdqquibtTpMAoY9qjzjGNnq3+GFXKYGj9K3+hKpcsag=
```

@xiaoxiangmoe Because 'opencode-desktop' inherits version, and node_modules from `opencode` every update to `opencode` breaks `opencode-desktop`. Therefore, it might be better to not depend on `opencode` and instead build all dependencies independently. We could also agree on updating `opencode` and `opencode-desktop` always together. What do others think? @GaetanLepage, @ryantm
