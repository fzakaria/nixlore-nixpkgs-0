From: "knightfemale" <knightfemale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/comfyui: add declarative custom node support; comfyui-custom-nodes.comfyui-crystools: init at 1.26.0
Date: Sun, 09 Aug 2026 08:05:01 +0000
Message-ID: <550095.c5230495134@nixpkgs.nixlore.dev>
In-Reply-To: <550095@nixpkgs.nixlore.dev>
References: <550095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550095#issuecomment-5230495134
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Thanks a lot for the thorough review — every comment was very helpful. I've addressed the feedback and restructured the PR accordingly.

Declarative customNodes moves to a separate PR

As you suggested, this PR was too much of a "klumpatsch". I've split it: this PR now covers only acceleration, extraPackages, models, and the related package parameters. The declarative customNodes interface will follow in a dedicated PR, where I can address the custom node contract — including the nested passthru.comfyui = { isCustomNode = true; installName = …; } shape you proposed — and build it as a proper Python package with dependencies merged through the package's overrides.

Why withManager was removed

- It was never functional on its own. It only added comfyui-manager to ComfyUI's Python environment; neither the comfyui wrapper nor the module's extraArgs passed --enable-manager, so the manager was never actually activated.
- It hardcoded a single package, which duplicates what the generic extraPackages interface now does. The equivalent behavior is simply services.comfyui.extraPackages = python3Packages: pkgs.python3Packages; [ comfyui-manager ].
- If you'd prefer to keep withManager for compatibility, I'm happy to restore it — but given it was never wired up to activate anything and has no stable release, removing it in favor of the generic interface seemed the cleaner path.

Happy to adjust anything per your preference.
