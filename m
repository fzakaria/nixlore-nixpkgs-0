From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cudaPackages.buildRedist: automatically remove runpath entries for stubs
Date: Mon, 10 Nov 2025 12:28:20 +0000
Message-ID: <459416.c3511331620@nixpkgs.nixlore.dev>
In-Reply-To: <459416@nixpkgs.nixlore.dev>
References: <459416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459416#issuecomment-3511331620
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This will mean users don't have to set LD_LIBRARY_PATH before running e.g. vLLM like
> 
> Why? Does vllm suffer from the hook ordering issue, ordering stubs left of driverLink in `DT_RUNPATH`?

It doesn't. I was shooting from the hip. vLLM doesn't suffer from the hook ordering issue. The vLLM derivation uses `autoAddDriverRunpath` and all of its C/C++ extensions have `/run/opengl-driver/lib` as the first entry in their `RUNPATH`s 😳. Looks like the vLLM gotcha is due to it using ctypes. Thanks for pointing me in the right direction.
