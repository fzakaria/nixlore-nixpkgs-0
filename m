From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Fri, 31 Oct 2025 02:19:34 +0000
Message-ID: <437723.c3471044964@nixpkgs.nixlore.dev>
In-Reply-To: <437723@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#issuecomment-3471044964
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. The safe and conservative path forward here is to revert changes to check-meta and drop these three lines: https://github.com/NixOS/nixpkgs/blob/3ad342b28e77b93e768c1be116723ace1ce9d70b/pkgs/development/cuda-modules/buildRedist/default.nix#L378-L381.

2. After reflection, I'm inclined to support sneaking in the "global cuda or no cuda" change, adjusting the remediation message https://github.com/NixOS/nixpkgs/pull/456908, and reverting the `allowlist` change.

For the rest of the PR, my review is still in progress, but I feel fairly confident there are no other "breakers" or other impact on other parts of Nixpkgs. The CUDA-specific change is somewhat inherently massive, due to schema updates upstream and due to our tech debt. OTOH it was necessitated by the python stuff. Splitting up into smaller PRs would've been possible, but surely at the cost of another burnout. I suggest that we choose from options 1 or 2
