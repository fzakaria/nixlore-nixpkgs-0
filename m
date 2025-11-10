From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fish: 4.1.2 -> 4.2.0
Date: Mon, 10 Nov 2025 17:59:59 +0000
Message-ID: <460330.r3444496165@nixpkgs.nixlore.dev>
In-Reply-To: <460330@nixpkgs.nixlore.dev>
References: <460330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460330#pullrequestreview-3444496165
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This breaks `fish_patched-completion-generator` (from `nixos/modules/programs/fish.nix`) with the following error due to a file being gone:
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/yijnd98rbb77vx0ll37ajwfaalkvbrkk-fish-4.2.0/share/fish/tools/create_manpage_completions.py
unpacking source archive /nix/store/yijnd98rbb77vx0ll37ajwfaalkvbrkk-fish-4.2.0/share/fish/tools/deroff.py
cp: cannot stat '/nix/store/yijnd98rbb77vx0ll37ajwfaalkvbrkk-fish-4.2.0/share/fish/tools/deroff.py': No such file or directory
do not know how to unpack source archive /nix/store/yijnd98rbb77vx0ll37ajwfaalkvbrkk-fish-4.2.0/share/fish/tools/deroff.py
```
Some adjustment will be needed to not render the module essentially unusable.
