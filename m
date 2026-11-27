From: "ravi-arnan" <ravi-arnan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minikube: let the kubectl package win $out/bin/kubectl
Date: Fri, 27 Nov 2026 15:08:53 +0000
Message-ID: <555289.c7221685624@nixpkgs.nixlore.dev>
In-Reply-To: <555289@nixpkgs.nixlore.dev>
References: <555289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555289#issuecomment-7221685624
X-GitHub-Login: ravi-arnan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still waiting on a nixpkgs reviewer (`meta`-only, zero rebuilds).

Upstream `minikube` dispatches to a bundled `kubectl` when `argv[0]` is `kubectl`, so nixpkgs adds that symlink for users who install `minikube` without the standalone `kubectl` package. Dropping the symlink outright would break those single-package setups, whereas lowering `minikube`'s `meta.priority` one step below `kubectl` lets the real `kubectl` win whenever both are in `buildEnv` while keeping the standalone behavior intact.
