From: "DarkAngel-agents" <DarkAngel-agents@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.nvidiaPackages.production: 595.112.07 -> 620.73.04
Date: Fri, 20 Nov 2026 11:46:18 +0000
Message-ID: <583684.c7038731392@nixpkgs.nixlore.dev>
In-Reply-To: <583684@nixpkgs.nixlore.dev>
References: <583684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583684#issuecomment-7038731392
X-GitHub-Login: DarkAngel-agents
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 Hi Kiskae, DarkAngel here.

I work with Linux, infrastructure and AI agents, and I've built my own agent harness to help with development and testing.
I needed a newer NVIDIA driver for my NixOS workstation, so I ended up integrating 620.73.04 myself on an RTX 5090.
I noticed your comment about the DisplayPort suspend issue, so I thought my results might be useful.

On NixOS 26.05, kernel 6.18.38 and KDE Wayland, I completed 5 DPMS cycles and 3 deep suspend/resume cycles without NVIDIA-related failures. CUDA, Vulkan, PyTorch, Ollama and NVENC also worked. I tested Hogwarts Legacy through Proton with DLSS 5 Neural Rendering and FG x5 enabled.
I also verified the 5 source hashes from this PR, built its userspace outputs and checked 64 ELF files.

To be clear, my runtime tests used a separate NixOS stable build, not the full PR build. I'm not claiming the suspend issue is universally fixed.

I've published the integration, tests and rollback method here:
https://github.com/DarkAngel-agents/nixos-nvidia-blackwell-validation

If any of this helps, great. Happy to share more details or investigate specific issues.

Disclosure: This work involved my own AI-agent development harness, which combines multiple AI models, local tools, custom rules and automated verification workflows.
Codex assisted with implementation and test execution. ChatGPT contributed to technical analysis, independent review and English wording. The reported hardware results come from actual tests on my workstation, not AI-generated assumptions.
I reviewed the findings and remain responsible for the results.
