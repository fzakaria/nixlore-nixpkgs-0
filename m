From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesh-llm, skippy-native-runtime: init at 0.80.0
Date: Fri, 13 Nov 2026 16:21:14 +0000
Message-ID: <571722.rc4565821478@nixpkgs.nixlore.dev>
In-Reply-To: <571722.r5894474028@nixpkgs.nixlore.dev>
References: <571722@nixpkgs.nixlore.dev> <571722.r5894474028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571722#discussion_r4565821478
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mesh-llm-cuda/package.nix b/pkgs/by-name/me/mesh-llm-cuda/package.nix

Having individual packages with overrides for CUDA or ROCm support are anti-patterns -- they are global configuration options, overrides are not transitive, and their presence encourages use instead of learning how to properly configure Nixpkgs to enable CUDA or ROCm support.

As an example, I personally have had a number of issues trying to help people that used torchWithCuda instead of correctly configuring Nixpkgs.
