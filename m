From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cuda-modules: avoid unnecessary re-evaluations
Date: Fri, 21 Nov 2025 16:35:43 +0000
Message-ID: <462761.rc2550345530@nixpkgs.nixlore.dev>
In-Reply-To: <462761.rc2543362716@nixpkgs.nixlore.dev>
References: <462761@nixpkgs.nixlore.dev> <462761.rc2543362716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462761#discussion_r2550345530
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/backendStdenv/default.nix b/pkgs/development/cuda-modules/backendStdenv/default.nix

`backendStdenv` uses `_cuda` to validate and produce attributes which are only knowable inside of a specific instance of the CUDA package set (e.g., `backendStdenv.hostRedistSystem`) and those are useful in determining whether to include or exclude packages (e.g., for Jetson).
