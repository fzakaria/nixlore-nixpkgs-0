From: "Janrupf" <Janrupf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: fix regression, propagating too much
Date: Sun, 02 Nov 2025 20:38:22 +0000
Message-ID: <457424.c3478281470@nixpkgs.nixlore.dev>
In-Reply-To: <457424@nixpkgs.nixlore.dev>
References: <457424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457424#issuecomment-3478281470
X-GitHub-Login: Janrupf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I mean is whether this PR should actually also be changed to strip out the references. The problem is that I don't understand why the changes in this PR prevent the references from showing up in the first place. As far as I can tell they are meta/debug information placed there by the compiler, and I'm missing the connection between removing the propagated inputs and the references going missing.

As far as I can tell a CUDA runtime library should never reference NVCC, and thus the issue may be lurking in other packages as well where it was just not found yet.
