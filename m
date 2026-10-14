From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: reduce runtime closures of CUDA packages
Date: Wed, 14 Oct 2026 13:00:31 +0000
Message-ID: <573995.c6168930207@nixpkgs.nixlore.dev>
In-Reply-To: <573995@nixpkgs.nixlore.dev>
References: <573995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573995#issuecomment-6168930207
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it make sense to wrap NVCC such that it doesn't leave those paths? That way you wouldn't need to fix it in consumers. I'm thinking about the current behavior and I'm not sure why it's desirable or we would want to keep those paths, ever.

EDIT: I'm investigating why nvlink does this and how I can either stop it (seems unlikely) or a clean way that wrap nvlink to remove it after the fact.

EDIT2: I'm prototyping something here: #574566.
