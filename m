From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: fix regression, propagating too much
Date: Mon, 03 Nov 2025 21:35:03 +0000
Message-ID: <457424.c3482694107@nixpkgs.nixlore.dev>
In-Reply-To: <457424@nixpkgs.nixlore.dev>
References: <457424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457424#issuecomment-3482694107
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As far as I can tell they are meta/debug information placed there by the compiler, and I'm missing the connection between removing the propagated inputs and the references going missing.

My hypothesis was NVCC might have started recording flags it picks up from `NVCC_{PREPEND,APPEND}_FLAGS`, `CUDAToolkit_INCLUDE_DIRS`, etc c. I didn't have the time to debug this further, but the fact that the direct reference did disappear corroborates this version.

> also be changed to strip out the references.

Yes, I think we merge this and https://github.com/NixOS/nixpkgs/pull/457803?
