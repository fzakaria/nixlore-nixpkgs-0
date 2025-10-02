From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/rke2: merge code with nixos/k3s
Date: Thu, 02 Oct 2025 18:58:40 +0000
Message-ID: <447847.c3362560334@nixpkgs.nixlore.dev>
In-Reply-To: <447847@nixpkgs.nixlore.dev>
References: <447847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447847#issuecomment-3362560334
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be nice to cover the auto deploy stuff in rke2 tests like in https://github.com/NixOS/nixpkgs/pull/401080

@rorosen Really glad you mentioned this, apparently the `manifests`/`autoDeployCharts` options weren't working... RKE2 was trying to open the generated manifests as `O_RDWR`, which didn't work since they were just `/nix/store` links. I can't really think of any good way to fix this short of a patch or upstream PR, so I borrowed your solution of making the generated manifests JSON instead of YAML which seems to have worked.

In any case I copied your changes to the tests from the other PR, and after the JSON fix they ran perfectly out of the box. We should probably also be testing `autoDeployCharts`, but that would require `./../` linking to or duplicating the k3s test's helm chart, which feels a bit dirty so I didn't include anything for now.
