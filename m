From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: swift on darwin
Date: Mon, 26 Jan 2026 15:33:35 +0000
Message-ID: <483584.c3800223870@nixpkgs.nixlore.dev>
In-Reply-To: <483584@nixpkgs.nixlore.dev>
References: <483584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483584#issuecomment-3800223870
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xanth glad to be of help! This is slightly off-topic and is a self-plug so feel free to ignore, but in the future you may find [`npc`](https://github.com/samestep/npc) useful in situations like this. For instance, if you also have [nom](https://github.com/maralorn/nix-output-monitor) installed, you could use `npc` to find the last working commit that also passed all the usual checks from `nixpkgs-unstable` (rather than just some random commit from `master`):

```
git clone https://github.com/xanth/nix-config.git
cd nix-config
git checkout 89fbde66b3c0ed14a9df611a281ace74d6e3bf2d
git apply --reverse flake.patch
nix flake lock
npc bisect start
npc checkout e8d16d2186d6ed9f047eb30948e97e7e01886d10
nom build --no-link .#darwinConfigurations.rhys-lap-osx.system
npc bisect good
npc checkout 48698d12cc10555a4f3e3222d9c669b884a49dfe
npc bisect bad
nom build --no-link .#darwinConfigurations.rhys-lap-osx.system
```

Then you just keep alternating between those `npc bisect` and `nom build` commands (using `^C` on the `nom build` if it looks like it's trying to build `swift` from source) until eventually you see that the last `nixpkgs-unstable` commit with a working `swift` was b579d443b37c9c5373044201ea77604e37e748c8, with a1bab9e494f5f4939442a57a58d0449a109593fe being the first broken `nixpkgs-unstable` commit:

```
done bisecting nixpkgs-unstable for flake input nixpkgs
a1bab9e494f5f4939442a57a58d0449a109593fe is the first bad commit
b579d443b37c9c5373044201ea77604e37e748c8 is the last good commit
```
