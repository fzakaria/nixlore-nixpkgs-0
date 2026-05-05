From: "KitsuneDev" <KitsuneDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steamvr-linux-fixes: init at 0.1.3
Date: Tue, 05 May 2026 19:22:03 +0000
Message-ID: <503456.rc3190992564@nixpkgs.nixlore.dev>
In-Reply-To: <503456.rc3142473982@nixpkgs.nixlore.dev>
References: <503456@nixpkgs.nixlore.dev> <503456.rc3142473982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503456#discussion_r3190992564
X-GitHub-Login: KitsuneDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steamvr-linux-fixes/package.nix b/pkgs/by-name/st/steamvr-linux-fixes/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +      wired headsets (Vive, Index, Beyond, PSVR2, etc), applying fixes such as correct
> +      refresh rate support, frame presentation latency via VK_KHR_present_wait,
> +      FIFO_LATEST_READY on NVIDIA, swapchain usage flags for Mesa, and a crash
> +      on zero-sized texture allocation.
> +
> +      Add to programs.steam.extraPackages to use with Steam on NixOS. The layer
> +      activates automatically via the Vulkan implicit layer mechanism and can be
> +      disabled at runtime by setting DISABLE_STEAMVR_LINUX_FIXES=1.

I thought "Add to programs.steam.extraPackages to use with Steam on NixOS. The layer activates automatically via the Vulkan implicit layer mechanism and can be disabled at runtime by setting DISABLE_STEAMVR_LINUX_FIXES=1." explained it pretty well. Do you have any suggestions on how I could make it clearer, or should I also document this somewhere else?

The upstream package uses `VK_ADD_LAYER_PATH` and `VK_INSTANCE_LAYERS` env vars as it expects the package to be installed in a location of the user's choice, but since this puts the JSON at `/usr/share/vulkan/implicit_layer.d/` in the Steam FHS, it automatically gets picked up by SteamVR.
