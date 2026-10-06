From: "knightfemale" <knightfemale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/comfyui: add an extraPackages option and drop withManager
Date: Tue, 06 Oct 2026 05:04:23 +0000
Message-ID: <570398.c6009707662@nixpkgs.nixlore.dev>
In-Reply-To: <570398@nixpkgs.nixlore.dev>
References: <570398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570398#issuecomment-6009707662
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000
Thanks for the review. Three of the suggestions are applied. On removing the or fallback I have to push back, because it breaks the module in the default configuration.

`oldArgs` only contains the arguments `callPackage` actually resolved — nixpkgs assembles them as `allArgs = intersectAttrs fargs autoArgs // args` — so a parameter that fell back to its default is not present in `oldArgs` at all:

```nix
extraPackages = ps: (oldArgs.extraPackages or (_: [ ]) ps) ++ (cfg.extraPackages ps);  # works
extraPackages = ps: oldArgs.extraPackages ps ++ cfg.extraPackages ps;                # attribute 'extraPackages' missing
```

With the second form, evaluation fails for every configuration that does not set `services.comfyui.extraPackages` explicitly — that is the default path, not an edge case:

```bash
error: attribute 'extraPackages' missing
   at .../nixos/modules/services/misc/comfyui.nix:14:25
    14|     extraPackages = ps: oldArgs.extraPackages ps ++ cfg.extraPackages ps;
```

`services.home-assistant` carries the same fallback for the same reason `(oldArgs.extraPackages or (_: [ ]) ps) ++ (cfg.extraPackages ps)`, so I left it in place.
