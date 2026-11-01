From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renderdoc: 1.46 -> 1.47
Date: Sun, 01 Nov 2026 23:53:02 +0000
Message-ID: <581517.c6565764714@nixpkgs.nixlore.dev>
In-Reply-To: <581517@nixpkgs.nixlore.dev>
References: <581517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581517#issuecomment-6565764714
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be possible with a full nixos test, or we could try and use `mesa.llvmpipeHook` in a simple build to run `VK_LOADER_DEBUG=all ENABLE_VULKAN_RENDERDOC_CAPTURE=1 renderdoccmd capture --capture-file some/output/path vkcube`. Then we we could even run the check in `installCheckPhase`.

The only challenge is sending that F12 key to do the capture. This might be possible with `xdotool`/`wtype` in a x11 session made by `xvfb-run`, or in a wayland session made with `wlheadless-run` or `cage`.
