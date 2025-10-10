From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/rke2: merge code with nixos/k3s
Date: Fri, 10 Oct 2025 18:42:38 +0000
Message-ID: <447847.c3391791860@nixpkgs.nixlore.dev>
In-Reply-To: <447847@nixpkgs.nixlore.dev>
References: <447847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447847#issuecomment-3391791860
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested the `autoDeployCharts` option with RKE2 a bit more thoroughly, and the current implementation apparently fails to install huge charts like [kube-prometheus-stack](https://github.com/prometheus-community/helm-charts/tree/main/charts/kube-prometheus-stack) due to https://github.com/k3s-io/helm-controller/issues/267, so the whole base64-encode-into-chartContent thing a no-go. I'll try to come up with some workaround, but for now this still needs a bit more work before it can be merged.
