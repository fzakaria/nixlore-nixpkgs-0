From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3: splices do not compose correctly
Date: Thu, 26 Feb 2026 08:45:57 +0000
Message-ID: <476822.c3965046526@nixpkgs.nixlore.dev>
In-Reply-To: <476822@nixpkgs.nixlore.dev>
References: <476822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476822#issuecomment-3965046526
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This concrete issue looks fixed on master:

```
julian@ms-a2 ~/S/nixpkgs ((46a8c22a))> nix repl --expr 'import ./. { localSystem = "x86_64-linux"; crossSystem = "aarch64-linux"; }'
Lix 2.94.0
Type :? for help.
Loading installable ''...
Added 26437 variables.
nix-repl> buildPackages.python3.pythonOnBuildForHost.pythonOnTargetForTarget
«derivation /nix/store/s2h0lp0m59cpragags7p355hhj7vrh1s-python3-3.13.12.drv»

nix-repl> buildPackages.python3.pythonOnTargetForTarget
«derivation /nix/store/10a5gw8ydwn7hhh4ria5wl6r1xw9m94y-python3-aarch64-unknown-linux-gnu-3.13.12.drv»

nix-repl> buildPackages.buildPackages.python3.pythonOnTargetForTarget
«derivation /nix/store/s2h0lp0m59cpragags7p355hhj7vrh1s-python3-3.13.12.drv»
```

🎉
