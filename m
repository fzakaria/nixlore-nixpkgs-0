From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/rke2: merge code with nixos/k3s
Date: Mon, 13 Oct 2025 15:45:00 +0000
Message-ID: <447847.c3398059005@nixpkgs.nixlore.dev>
In-Reply-To: <447847@nixpkgs.nixlore.dev>
References: <447847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447847#issuecomment-3398059005
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > with spec.bootstrap = true the helm-install pods can also access that service via localhost.
> 
> In a cluster with multiple server nodes this only works if all servers have the same static chart content (which is also recommended in [rancher/rke2#224 (comment)](https://github.com/rancher/rke2/issues/224#issuecomment-794210340)). We should document that for rke2 it's in the users responsibility to ensure that chart content is synchronized between all server nodes.

@rorosen This seems to be a problem with auto deploying manifests generally in both K3s and RKE2, so I added a warning (copied from upstream docs) to both options. Also accidentally force-pushed from the wrong repo at first so the diff is messy, [these](https://github.com/NixOS/nixpkgs/compare/6761d3d72ffdd5fc897e36f90663c28cfcca22d4..0368bdb98d0ac18ee8423dbf5fcf1211f199ffd1) are the actual changes.
