From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vllm: 0.16.0 -> 0.24.0
Date: Sun, 19 Apr 2026 14:16:03 +0000
Message-ID: <498040.c4276090788@nixpkgs.nixlore.dev>
In-Reply-To: <498040@nixpkgs.nixlore.dev>
References: <498040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498040#issuecomment-4276090788
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, this is how I got it to work with CUDA for now. PR briefly explains why I think it's safe enough to drop those deps for now. 

@CertainLach: https://github.com/CertainLach/nixpkgs/pull/3

At the same time though, I must say that 0.19 seems to work a bit worse for me, startup times are longer despite already pre-compiled/filled caches. Also sometimes during startup some background worker seems to die after waiting for something else. But I have no reason to believe this has anything to do with our PR here, nothing in the logs points to it. Rather some new memory profiling features or similar. Also sometimes doesn't react well to clean SIGTERM in my llama-swap setup.

So I'll have to dig around a bit deeper to see, for my personal setup and use.
