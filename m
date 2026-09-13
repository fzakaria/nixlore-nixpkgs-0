From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensplat: replace `cudatoolkit` with `cuda_nvcc`
Date: Sun, 13 Sep 2026 14:31:53 +0000
Message-ID: <561412.c5653896814@nixpkgs.nixlore.dev>
In-Reply-To: <561412@nixpkgs.nixlore.dev>
References: <561412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561412#issuecomment-5653896814
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm guessing this means that upstream named the variable CUDA_TOOLKIT but doesn't require the full thing but only nvcc? (And the toolkit is somehow bad? Or just bigger?)

Yes and yes. It pulls in a bunch of unnecessary CUDA deps. This also means anytime we bump or edit CUDA deps that are unused, we must rebuild this package because it is a reverse dependency. This slows down development for the team and also wastes valuable compute.
