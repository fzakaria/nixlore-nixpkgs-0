From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/documentation: use config.nix.package
Date: Sun, 18 Jan 2026 02:49:57 +0000
Message-ID: <481114.c3764793731@nixpkgs.nixlore.dev>
In-Reply-To: <481114@nixpkgs.nixlore.dev>
References: <481114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481114#issuecomment-3764793731
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with:

```
nix-repl> testSystem = (inputs.nixpkgs.lib.nixosSystem {system = "x86_64-linux"; modules = [ { system.stateVersion = "25.11"; nixpkgs.localSystem = { system = "x86_64-linux"; }; nixpkgs.crossSystem = { system = "aarch64-linux"; }; } ];})

nix-repl> (lib.getBin (testSystem.config.nix.package)).__spliced
{
  buildBuild = «derivation /nix/store/5yscp1nb1czpwl5983w3gwyryjigcg8b-nix-2.31.2+2.drv»;
  buildHost = «derivation /nix/store/5yscp1nb1czpwl5983w3gwyryjigcg8b-nix-2.31.2+2.drv»;
  buildTarget = «repeated»;
  hostHost = «derivation /nix/store/kvkfjqmazb4rvmfvmrfn1l0zw39ra5bh-nix-aarch64-unknown-linux-gnu-2.31.2+2.drv»;
  hostTarget = «repeated»;
}
```

Cross compilation should work
