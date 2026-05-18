From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: Use runtime instruction dispatch for massive speedups
Date: Mon, 18 May 2026 18:31:42 +0000
Message-ID: <518204.c4480725709@nixpkgs.nixlore.dev>
In-Reply-To: <518204@nixpkgs.nixlore.dev>
References: <518204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518204#issuecomment-4480725709
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> they do not enable it for cann and openvino

@yuannan Ah, thanks, I understand now.

I found this comment on the PR that added the flags to all except those docker images:

* https://github.com/ggml-org/llama.cpp/pull/12749#pullrequestreview-2743165250

> if any of these images are intended to be used on Arm (maybe Vulkan?), it would need the same logic as the CPU image to disable `GGML_BACKEND_DL` on Arm builds

I don't fully understand it; maybe `GGML_BACKEND_DL` doesn't work on ARM for some reason?

I asked upstream here whether the absence of the flags for those 2 Dockerfiles is purpose or an oversight:

* https://github.com/ggml-org/llama.cpp/issues/23292
