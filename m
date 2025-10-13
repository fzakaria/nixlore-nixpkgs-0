From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rgp: RadeonGPUProfiler broken
Date: Mon, 13 Oct 2025 11:01:38 +0000
Message-ID: <449593.c3397009344@nixpkgs.nixlore.dev>
In-Reply-To: <449593@nixpkgs.nixlore.dev>
References: <449593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449593#issuecomment-3397009344
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even without amdvlk, the rgp package still serves a well-enough purpose.
- RadeonGPUProfiler is the application that opens and displays captures, it works completely fine without amdvlk
- RadeonDeveloperPanel needs amdvlk to capture profiles on the _host machine_, though it is still possible to use it without amdvlk, when connecting to a remote machine that runs the RadeonDeveloperPanel server (that would need to be a Windows machine with the AMD Vulkan driver, so kinda edge case, but it does have use cases)
- RadeonDeveloperService is probably the least useful thing as it opens the server for RadeonDeveloperPanel and therefore only works with amdvlk
- RadeonGPUAnalyzer, RadeonMemoryVisualizer, RadeonRaytracingAnalyzer and rga all fall in the same bucket as RadeonGPUProfiler, they are used to open traces, so they work fine with and without amdvlk

RGP traces can be captured with both, amdvlk (through RadeonDeveloperPanel, hardle possible since amdvlk is dropped) and radv.
For radv, one needs to set [MESA_VK_TRACE](https://docs.mesa3d.org/envvars.html#envvar-MESA_VK_TRACE).
