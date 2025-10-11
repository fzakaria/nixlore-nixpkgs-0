From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/rke2: merge code with nixos/k3s
Date: Sat, 11 Oct 2025 12:13:01 +0000
Message-ID: <447847.c3393250985@nixpkgs.nixlore.dev>
In-Reply-To: <447847@nixpkgs.nixlore.dev>
References: <447847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447847#issuecomment-3393250985
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a bit more reading through the upstream issue and testing I figured out that RKE2 *does* serve the static content, it just does so at :9345 instead of via the apiserver, and with `spec.bootstrap = true` the helm-install pods can also access that service via localhost.

I'm not exactly sure what the implications of setting `spec.bootstrap` are (though grepping through the rke2 codebase [this](https://github.com/k3s-io/helm-controller/blob/4ed68f1ecd2ba59cdf5090fb2c166f7055f8cf99/pkg/helm/controller.go#L273-L304) seems to be the only place it's used, and it seems to pretty much only set hostNetwork and some tolerations to prevent pods being scheduled before the helm install finishes?), but I've tested deploying all charts on my infra (incl. kube-prometheus-stack) like this and it seems to work fine.

We could probably auto-detect if a chart is too big to fit into `chartContent` and only use this method in that case, but I feel like that'd unnecessarily complicate things. Either way, `autoDeployCharts` works properly now (and has been thoroughly tested by yours truly).
