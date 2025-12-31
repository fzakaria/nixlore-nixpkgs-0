From: "vaelendev" <vaelendev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: AMD Radeon RX 6700 GPU timeout and Vulkan ICD discovery failure on NixOS
Date: Wed, 31 Dec 2025 21:42:28 +0000
Message-ID: <475609.c3702937552@nixpkgs.nixlore.dev>
In-Reply-To: <475609@nixpkgs.nixlore.dev>
References: <475609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475609#issuecomment-3702937552
X-GitHub-Login: vaelendev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@OrgunTheExplorer 
From my research AMDVLK is discontinued on NixOS 25.11, so Mesa/RADV is the only AMD Vulkan driver available.

Important detail: when running under steam-run, or Steam, I do not need to force VK_ICD_FILENAMES. Vulkan is found automatically in those environments, however, the result is still the same: the first launch works, and on the 2nd or 3rd launch the GPU hits a ring timeout and resets in loop and i need to force restart trough the power button.

Regardless of the environment or how Vulkan is discovered, the issue consistently occurs: the first launch works, but subsequent launches result in GPU ring timeouts and resets, pointing clearly to RADV + amdgpu + kernel instability on NixOS, not ICD selection or missing AMDVLK.
