From: "Janrupf" <Janrupf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: fix regression, propagating too much
Date: Sun, 02 Nov 2025 20:25:09 +0000
Message-ID: <457424.c3478265249@nixpkgs.nixlore.dev>
In-Reply-To: <457424@nixpkgs.nixlore.dev>
References: <457424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457424#issuecomment-3478265249
X-GitHub-Login: Janrupf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if https://github.com/NixOS/nixpkgs/pull/457803 approach would be preferable? As in, is it actually a good idea to propagate `stdenv.cc` in nvcc and then strip out references after the fact? I'm not entirely sure what the reasoning behind the cuda hook propagation is, but at least in my mind it makes sense that a package which depends on nvcc also depends on gcc
