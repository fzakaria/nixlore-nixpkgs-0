From: "Janrupf" <Janrupf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: fix regression, propagating too much
Date: Sat, 01 Nov 2025 03:19:10 +0000
Message-ID: <457424.c3475574838@nixpkgs.nixlore.dev>
In-Reply-To: <457424@nixpkgs.nixlore.dev>
References: <457424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457424#issuecomment-3475574838
X-GitHub-Login: Janrupf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What exactly were you grepping for in `libonnxruntime_providers_cuda.so`? Keep in mind that not the full store path was in there, but only a prefix (grepping for the hash part of `nvcc` did yield it for me, so `ygd3s9zm1pf77n3q3ac63v58www5scbc` - not the full path and without the name). I'd be really confused if this change removed the reference magically from the binary, because it was embedded in the `.nv_fatbin` section in the ELF. Context was `! -L /nix/store/ygd3s9zm1pf77n3q3ac63v58www5scbc-9`
