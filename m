From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llvm
Date: Wed, 12 Nov 2025 19:25:57 +0000
Message-ID: <460725.c3523553382@nixpkgs.nixlore.dev>
In-Reply-To: <460725@nixpkgs.nixlore.dev>
References: <460725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460725#issuecomment-3523553382
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, that's different than what's on GitHub. Also `0.1.0` is different than `0.1`, the instructions on FlakeHub show `0.1` and not `0.1.0`. I evaluated your config and found you do have an overlay:
```
nix-repl> builtins.elemAt darwinConfigurations.M-02877.config.nixpkgs.overlays 0
«lambda @ /nix/store/92r5an70ip3fq73k2l1v4j8p7fbdbwm1-source/overlay.nix:2:1
```

Though it looks like it shouldn't cause any particularly large rebuilds. I did see the activation derivation is causing a rebuild of the stdenv but idk why. I am not familiar enough with nix-darwin to know why.
