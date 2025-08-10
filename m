From: "xNefas" <xNefas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llama-swap: init at 156, nixos/llama-swap: init module
Date: Sun, 10 Aug 2025 17:46:51 +0000
Message-ID: <431871.c3172791737@nixpkgs.nixlore.dev>
In-Reply-To: <431871@nixpkgs.nixlore.dev>
References: <431871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431871#issuecomment-3172791737
X-GitHub-Login: xNefas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having this issue when trying to grab the package from an input of which the URL is the PR's original repository.

```
nix log /nix/store/8bmwhg1hhbv1if6yh1ifwh6l6rhlncnp-llama-swap-149-go-modules.drv
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/jg46sjjnb3g57hdd3ijv70s5sfb35qgy-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing npmConfigHook
Configuring npm

ERROR: no dependencies were specified
Hint: set `npmDeps` if using these hooks individually. If this is happening with `buildNpmPackage`, please open an issue.
```

`npmDeps` is clearly set in the original derivation's definition, yet it fails to build on my system. Refer to [my configuration](https://gitlab.com/thomasyou03/re-nixos/-/tree/5ca9deb55597a115a6de182ca2aef3c4497bd7d6) as to how I'm importing it.
rg with 'llama-swap' should find any relevant bits, if you'd like to help me out.
