From: "KitsuneDev" <KitsuneDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steamvr-linux-fixes: init at 0.1.3
Date: Wed, 29 Apr 2026 02:30:31 +0000
Message-ID: <503456.rc3158282426@nixpkgs.nixlore.dev>
In-Reply-To: <503456.rc3142473982@nixpkgs.nixlore.dev>
References: <503456@nixpkgs.nixlore.dev> <503456.rc3142473982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503456#discussion_r3158282426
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

@coolGi69 As long as you add it to Steam as a package, Vulkan should do the rest of the job and get it loaded. All you really need is:

```
programs.steam = {
  extraPackages = with pkgs; [
    linux
  ];
};
