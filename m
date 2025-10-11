From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6.qtbase: build with jemalloc
Date: Sat, 11 Oct 2025 13:56:27 +0000
Message-ID: <450577.c3393352735@nixpkgs.nixlore.dev>
In-Reply-To: <450577@nixpkgs.nixlore.dev>
References: <450577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450577#issuecomment-3393352735
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would also add that glibc's allocator is very bad with typical allocation behavior of multi-threaded C++ apps, sometimes allocating GBs and never releasing. Partially thanks to the default being 8 malloc arenas per CPU core/thread on 64 bit platforms. Jemalloc should be way better.
