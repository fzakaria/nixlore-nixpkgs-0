From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools: pullImage of nixos/nix 2.28.5 or later fails with "not allowed to refer to other store paths"
Date: Sat, 27 Sep 2025 06:34:13 +0000
Message-ID: <445481.c3341308102@nixpkgs.nixlore.dev>
In-Reply-To: <445481@nixpkgs.nixlore.dev>
References: <445481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445481#issuecomment-3341308102
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is more of a fundamental nix docker image problem, since it itself is built using nixpkgs 25.05. Store paths inevitably sneak it and some of those happen to be in the build closure of the FOD leading to this error. Prior versions <= 2.28.4
were built with a pre-branch off nixpkgs 24.11. Off the top of my head I can't think of a good solution.

cc @NixOS/nix-team
