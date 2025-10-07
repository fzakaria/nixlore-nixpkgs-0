From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/rke2: merge code with nixos/k3s
Date: Tue, 07 Oct 2025 12:03:13 +0000
Message-ID: <447847.c3376579729@nixpkgs.nixlore.dev>
In-Reply-To: <447847@nixpkgs.nixlore.dev>
References: <447847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447847#issuecomment-3376579729
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rorosen You're right, I completely missed that `%{KUBERNETES_API}%` usage in `mkHelmChartCR`. I intentionally put `charts` into `k3s.nix` since RKE2 doesn't support `/server/static` from my testing, probably for security reasons since the files there are public in k3s.

According to https://github.com/rancher/rke2/issues/224 (and just looking at the rke2-* manifest files in my deployment), upstream packages their default charts by base64-encoding them into `chartValues`. The easiest way to implement that from our side would probably be some sort of `runCommand`/`readFile` chain like what's used in `fromYaml`, I'll see what I can come up with.
