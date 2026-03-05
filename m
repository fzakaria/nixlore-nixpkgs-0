From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level/packages-info: pre-evaluate output paths
Date: Thu, 05 Mar 2026 13:18:00 +0000
Message-ID: <487944.c4005002489@nixpkgs.nixlore.dev>
In-Reply-To: <487944@nixpkgs.nixlore.dev>
References: <487944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487944#issuecomment-4005002489
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> RAM usage will be quite high now. Roughly 60G after this PR, I'd say. (multiple of what it is) So if we do this, we certainly need that big-parallel flag. Also the total runtime increases to a multiple (of the 1 minute it was)

Note that this gets build from scratch in every GitHub CI run and every nixpkgs/nixos Hydra jobset, so this was design with performance in mind, the transformation we did on `outputs` was only done because that's the format what nix-env spits out and that I did not yet have time to investigate what of our infra is making use of that. I will probably remove that transformation close to the next NixOS release so that we don't have such a long time when we need to support 2 versions of the format.

> the `packages.json.br` bumps from 9.1 to 23.0 MiB.

Unrelated tangent: I also was not happy about the design how the cpe's where add also increased the size by more than it should have.
