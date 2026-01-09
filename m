From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-25.11] k3s: update all packages
Date: Fri, 09 Jan 2026 14:22:48 +0000
Message-ID: <477410.r3644135940@nixpkgs.nixlore.dev>
In-Reply-To: <477410@nixpkgs.nixlore.dev>
References: <477410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477410#pullrequestreview-3644135940
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running the tests I think the version thing does actually break 1.31, the `auto-deploy-helm` test fails with this:
```
machine # [  236.594302] k3s[924]: E0108 18:15:59.827011     924 pod_workers.go:1301] "Error syncing pod, skipping" err="failed to \"StartContainer\" for \"helm\" with InvalidImageName: \"Failed to apply default image tag \\\"rancher/klipper-helm:\\\": couldn't parse image name \\\"rancher/klipper-helm:\\\": invalid reference format\"" pod="kube-system/helm-install-advanced-zckdl" podUID="1fb376a4-94f2-42dd-8719-eb17420888af"
```
So we probably need to mark it broken either way. And on that topic, can we even backport the builder changes if they break 1.31 like this? It could be fine since it's EOL and marked as such, but I'm not sure.
