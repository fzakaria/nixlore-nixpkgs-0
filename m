From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nvidia-container-toolkit: CDI generator may run before NVIDIA driver is loaded
Date: Thu, 23 Oct 2025 18:26:32 +0000
Message-ID: <451912.c3438511387@nixpkgs.nixlore.dev>
In-Reply-To: <451912@nixpkgs.nixlore.dev>
References: <451912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451912#issuecomment-3438511387
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @taha-yassine, @ConnorBaker!

I have finished https://github.com/NixOS/nixpkgs/pull/452645. It is a very simple script at this time that just matches the number of devices `/dev/nvidiaN` with the number of entries at `/proc/driver/nvidia/gpus`.

The main problem that I found is that we cannot use `udev` in this case (at least yet). In NixOS, udev does not know about `/dev/nvidiaN` devices, as they are created manually with `mknod` at https://github.com/NixOS/nixpkgs/blob/c02897312c1160565afaa10e285ba6b6a2550d32/nixos/modules/hardware/video/nvidia.nix#L381 instead of with the udev kernel API.

This implies you cannot do things like `udevadm wait --settle /dev/nvidia1 /dev/nvidia2`, as udev does not know about these devices. You can check with `udevadm info /dev/nvidia0` for example.

If you find the time to check it out it would be great; if something relevant changes I'd be extremely glad to update that logic to use `udev` correctly instead.

I also went with the most direct approach to not overcomplicate nixos options: we wait for all devices. If you think we should have an explicit list of devices in nixos options, let me know.
