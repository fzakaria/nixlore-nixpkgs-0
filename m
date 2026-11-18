From: "wykurz" <wykurz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rcp: Eval using the current stdenv, not another one
Date: Wed, 18 Nov 2026 22:45:55 +0000
Message-ID: <590079.r5966415845@nixpkgs.nixlore.dev>
In-Reply-To: <590079@nixpkgs.nixlore.dev>
References: <590079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590079#pullrequestreview-5966415845
X-GitHub-Login: wykurz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi Ross.

I understand the concern about evaluating an additional stdenv, and I’m open to restructuring the package to address it. However, the default rcp package needs to retain a portable, statically linked rcpd.

With --auto-deploy-rcpd, rcp copies its bundled daemon to the source/destination hosts over SSH and executes it there. Those hosts need not have Nix installed, and deployment transfers only the executable. A dynamically linked nixpkgs daemon would require its particular loader and libraries under /nix/store, which those hosts generally won’t have.

This is why we use static musl builds. The behavior and rationale are documented in Automatic Deployment (https://github.com/wykurz/rcp/blob/v0.42.0/docs/remote_copy.md#automatic-deployment) and Static Binary Distribution (https://github.com/wykurz/rcp/blob/v0.42.0/docs/remote_copy.md#static-binary-distribution).

Making pkgsStatic.rcp available separately doesn’t preserve that behavior for users installing the default package. They reasonably expect automatic deployment to work, and a failure to launch the remote daemon won’t tell them that they needed a different Nix package variant. Users should not need to understand this packaging distinction to use the feature.

Could we address the evaluation issue while preserving the static default? I’m flexible about how the Nix expression achieves this; the requirement is that the normal installation continues to provide a daemon that can be deployed to supported Linux hosts without installing Nix or additional runtime libraries there.
