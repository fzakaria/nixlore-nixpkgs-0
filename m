From: "n3oney" <n3oney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: nixos/nix `buildMachines.speedFactor` relative to localhost
Date: Thu, 23 Jul 2026 13:45:09 +0000
Message-ID: <450705.c5059139932@nixpkgs.nixlore.dev>
In-Reply-To: <450705@nixpkgs.nixlore.dev>
References: <450705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450705#issuecomment-5059139932
X-GitHub-Login: n3oney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, you can add the local machine as a builder like this:
```
local?root=/nix/store x86_64-linux - 16 1
```
I've tested this:
```
nix build --expr '(import <nixpkgs> {}).runCommand "test-build" {} "echo Hello! > $out"' \
    --max-jobs 0 --impure -L \
    --option builders 'local?root=/nix/store x86_64-linux - 16 1'
```
and it did, indeed, build locally, with `Hello!` being in ./result.

I've also confirmed that even after setting the max-jobs in the nix config to 0, this still works, so I think it's a good workaround - add your local machine to the buildMachines with your described factors, and set the max-jobs on your local machine to 0.

Edit: this actually is not correct, it creates a second store in /nix/store/nix/store. Using ?root=/ just makes it wait for lock.
