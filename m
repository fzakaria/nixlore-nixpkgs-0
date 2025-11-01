From: "Janrupf" <Janrupf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: fix regression, propagating too much
Date: Sat, 01 Nov 2025 03:36:27 +0000
Message-ID: <457424.c3475711335@nixpkgs.nixlore.dev>
In-Reply-To: <457424@nixpkgs.nixlore.dev>
References: <457424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457424#issuecomment-3475711335
X-GitHub-Login: Janrupf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might also be worth testing with multiple compute capabilities enabled - the problem with the hashes occurred in fatbin sections, I think those are only present when multiple compute capabilities are enabled?

EDIT: If I read the compiler documentation at https://docs.nvidia.com/cuda/cuda-compiler-driver-nvcc/, section 5.6.2 this indeed sounds like fatbin is only emitted when multiple compute capabilities are enabled
