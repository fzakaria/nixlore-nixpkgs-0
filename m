From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: incus: missing incus-agent.exe
Date: Thu, 25 Sep 2025 20:50:34 +0000
Message-ID: <446091.c3335901462@nixpkgs.nixlore.dev>
In-Reply-To: <446091@nixpkgs.nixlore.dev>
References: <446091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446091#issuecomment-3335901462
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We'll want to mimic the architecture logic the zabbly repo is doing, e.g. only build x86/windows when on x86.

We also do some setup for the agent in to [create the agent_loader output](https://github.com/NixOS/nixpkgs/blob/e643668fd71b949c53f8626614b21ff71a07379d/pkgs/by-name/in/incus/generic.nix#L142-L148) which is then loaded in a guest with [virtualisation.incus.agent](https://github.com/NixOS/nixpkgs/blob/e643668fd71b949c53f8626614b21ff71a07379d/nixos/modules/virtualisation/incus-agent.nix) but I'm not sure what or if would need to be changed in the agent_loader output to work.

You should be able to exercise the existing agent config in linux by building the VM test, e.g. `nix-build -A nixosTests.incus-lts.virtual-machine`

Feel free to ask questions in here, or I'm also available on matrix in #lxc:nixos.org
