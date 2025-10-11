From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/rke2: merge code with nixos/k3s
Date: Sat, 11 Oct 2025 10:27:32 +0000
Message-ID: <447847.c3393160490@nixpkgs.nixlore.dev>
In-Reply-To: <447847@nixpkgs.nixlore.dev>
References: <447847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447847#issuecomment-3393160490
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could make it optional that the chart is prefetched and placed on the node during build time. Users could say e.g. `prefetch = false;` for big charts and then the module sets `spec.chart`, `spec.repo` and `spec.version` in the Helm CR instead of writing to `spec.chartContent`. This works for rke2 and k3s in the same way. Unfortunately, this wouldn't work for airgapped nodes but this is a general limitation of rke2, not of the Nix module. I think it's fair if the module only provides a convenient API for the available features of rke2 and thus exposes users to the same limitations.

Of course it should also be documented that prefetched big charts won't work for rke2 nodes.
