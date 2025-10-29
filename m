From: "aschoettler" <aschoettler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-option: fails when flake.nix is not at the root of a local git repo
Date: Wed, 29 Oct 2025 03:28:34 +0000
Message-ID: <436214.c3459478524@nixpkgs.nixlore.dev>
In-Reply-To: <436214@nixpkgs.nixlore.dev>
References: <436214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436214#issuecomment-3459478524
X-GitHub-Login: aschoettler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was an issue I came across today. I prepared a minimal example in a new repo and steps to reproduce it, and show why the workaround doesn't work. It strikes me as counter-intuitive that the cli tool has an option to provide a flake ref when there are significant constraints on where the flake can be. Is there an alternative place to raise this issue or contribute this example?

https://github.com/aschoettler/nixpkgs-436214

(from the linked readme):

# Steps to Reproduce

**Failure for flake in a git repo**

In any temporary directory, run the following:

```sh
git clone https://github.com/aschoettler/nixpkgs-436214.git .
pushd foo/bar/baz
nix flake check . && echo "Check Succeeded"
nix build .#nixosConfigurations.default.config.system.build.toplevel && echo "Build Succeeded"
nixos-rebuild --flake .#default build && echo "nixos-rebuild build OK"
nixos-rebuild --flake .#default repl || echo "❌ nixos-rebuild repl FAILED"
nixos-option -F "$PWD#default" || echo "❌ nixos-option FAILED with error 'attribute nixosConfigurations missing'"
popd
```

**Failures for flake not in a git repo**

In an empty directory, run the following:

```sh
nix flake init --refresh -t 'github:aschoettler/nixpkgs-436214#default'
pushd bar/baz
nix flake check --impure . || echo "❌ Check FAILED"
nix build --impure .#nixosConfigurations.default.config.system.build.toplevel || echo "❌ Build FAILED"
nixos-rebuild --impure --flake .#default build || echo "❌ nixos-rebuild build FAILED"
nixos-rebuild --impure --flake .#default repl || echo "❌ nixos-rebuild repl FAILED"
nixos-option -F "$PWD#default" || echo "❌ nixos-option FAILED with error 'path /nix/resources.nix does not exist'"
popd
```
