From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg-headless: disable cuda-llvm support on Darwin
Date: Mon, 15 Jun 2026 14:40:50 +0000
Message-ID: <531960.c4709082362@nixpkgs.nixlore.dev>
In-Reply-To: <531960@nixpkgs.nixlore.dev>
References: <531960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531960#issuecomment-4709082362
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd like to know why we're building with an unwrapped clang? That sounds wrong.

https://github.com/NixOS/nixpkgs/pull/518519 changed the ffmpeg derivation to use an unwrapped Clang when building cuda-llvm support, specifically https://github.com/NixOS/nixpkgs/commit/817b0e1338faca6deebeb9fca8beeef8409dbeea.

> I agree that it makes sense to disable any cuda support on darwin. Your changes disable the cuda-llvm feature independently of platform though?

I initially disabled it on Darwin, but cuda-nvcc is set based on `config.cudaSupport`. It seemed better (more consistent) to default both the same way, but I can use `!stdenv.hostPlatform.isDarwin` for cuda-llvm instead.

> (Please also reword the commit title to summarise the change rather than the intended effect.)

I’ll do that later today and update the PR as well to reflect the updated title.
