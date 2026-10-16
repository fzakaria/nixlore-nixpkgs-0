From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesh-llm, skippy-native-runtime: init at 0.80.0
Date: Fri, 16 Oct 2026 08:45:02 +0000
Message-ID: <571722.c6211676141@nixpkgs.nixlore.dev>
In-Reply-To: <571722@nixpkgs.nixlore.dev>
References: <571722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571722#issuecomment-6211676141
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed a few fixes:
- mesh-llm-rocm now has rocm-smi on PATH, which mesh-llm needs to detect AMD GPUs.
- The service gets hostname on its PATH until Mesh-LLM/mesh-llm#2444 is released, and the VM test checks the host name.
- Added MemoryDenyWriteExecute; GPU inference still works on CUDA (Jetson Orin Nano) and Vulkan. I left out DeviceAllow, since it makes the Jetson silently fall back to the CPU.

Apart from mesh-llm-rocm, the packages are unchanged.
