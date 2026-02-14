From: "cmspam" <cmspam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11
Date: Sat, 14 Feb 2026 03:38:32 +0000
Message-ID: <489947.c3900660867@nixpkgs.nixlore.dev>
In-Reply-To: <489947@nixpkgs.nixlore.dev>
References: <489947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489947#issuecomment-3900660867
X-GitHub-Login: cmspam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It doesn't seem to work with the latest Nvidia driver on unstable. To be precise, with: `hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.latest;`
> 
> ```
> 	# NVIDIA | GPU = Ampere
> 	services.xserver.videoDrivers = [ "nvidia" ];
> 	hardware =
> 	{
> 		graphics =
> 		{
> 			enable = true;
> 			enable32Bit = true;
> 		};
> 
> 		nvidia =
> 		{
> 			# Open source kernel module
> 			open = true;
> 
> 			# Sicherstellen das der neuste verfügbarer Treiber verwendet wird
> 			package = config.boot.kernelPackages.nvidiaPackages.latest;
> 
> 			modesetting.enable = true;
> 			powerManagement.enable = true;
> 		};
> 	};
> ```

Yes, you have to patch that version. Just use the cachyos patch, in my configuration above for the package = section to resolve it for now.
The PR submitted https://github.com/NixOS/nixpkgs/pull/490123 would resolve this.
