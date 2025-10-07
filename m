From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/rke2: merge code with nixos/k3s
Date: Tue, 07 Oct 2025 11:44:42 +0000
Message-ID: <447847.c3376520818@nixpkgs.nixlore.dev>
In-Reply-To: <447847@nixpkgs.nixlore.dev>
References: <447847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447847#issuecomment-3376520818
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> RKE2 was trying to open the generated manifests as O_RDWR

That `O_RDWR` opening sucks, but templating JSON is fine as the auto deploy controller works with both, JSON and YAML. I also like how it's structured now in the sense that options and config can be extended and overridden. I think we can work very well with this structure in the future.

However, the `autoDeployCharts` option won't work for RKE2 as is. `autoDeployCharts` depends on static chart content that is placed in `/var/lib/rancher/k3s/server/static/` so the `%{KUBERNETES_API}%` special variable can be used in the `HelmChart` custom resource (as described in https://docs.k3s.io/helm#using-the-helm-controller). The placement of the static chart file is currently only used in the k3s module, so it won't work for rke2.

I wonder if it just works placing charts into `/var/lib/rancher/rke2/server/static/`, the RKE2 docs don't mention it but the rest looks similar enough to k3s that it may work the same way.
