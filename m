From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gpt4all-cuda: use gcc12 for cuda (fixes build)
Date: Sat, 16 Aug 2025 15:21:50 +0000
Message-ID: <434165.r3125897982@nixpkgs.nixlore.dev>
In-Reply-To: <434165@nixpkgs.nixlore.dev>
References: <434165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434165#pullrequestreview-3125897982
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

GCC 12 is EOL and about to be removed. Current versions of CUDA support up to GCC 14. I believe you want to use `stdenv' = if cudaSupport then cudaPackages.backendStdenv else stdenv;` here.

Edit: Okay, I see that that was tried and there is another issue here. But we shouldn’t be adding more references to GCC 12. Perhaps using another CUDA version will fix this?
