From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11
Date: Sat, 14 Feb 2026 03:35:27 +0000
Message-ID: <489947.c3900648051@nixpkgs.nixlore.dev>
In-Reply-To: <489947@nixpkgs.nixlore.dev>
References: <489947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489947#issuecomment-3900648051
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't seem to work with the latest Nvidia driver on unstable. To be precise, with:
`hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.latest;`

```
	# NVIDIA | GPU = Ampere
	services.xserver.videoDrivers = [ "nvidia" ];
	hardware =
	{
		graphics =
		{
			enable = true;
			enable32Bit = true;
		};

		nvidia =
		{
			# Open source kernel module
			open = true;

			# Sicherstellen das der neuste verfügbarer Treiber verwendet wird
			package = config.boot.kernelPackages.nvidiaPackages.latest;

			modesetting.enable = true;
			powerManagement.enable = true;
		};
	};
```
