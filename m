From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No driver found for AMD GPU after recent drop of amdvlk
Date: Tue, 10 Mar 2026 03:34:35 +0000
Message-ID: <498169.c4028404814@nixpkgs.nixlore.dev>
In-Reply-To: <498169@nixpkgs.nixlore.dev>
References: <498169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498169#issuecomment-4028404814
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing listed under `systemctl --failed` and I have not yet seen anything suspicious in `dmesg` or `journalctl -b0`.

I noticed that when I add `mesa` to my packages or `environment.systemPackages`, `vulkaninfo` succeeds.
So here is another `VK_LOADER_DEBUG=driver vulkaninfo --summary` with `mesa` added to `environment.systemPackages`:
[vulkaninfo_nixpkgs_mesa.txt](https://github.com/user-attachments/files/25858448/vulkaninfo_nixpkgs_mesa.txt)

The driver seems to work as well. I can run `vkcube` to see the spinning cube.
Mesa should be installed either way, yet vkcube and vulkantools fail, when I don't add mesa to my systemPackages / packages.
However, `/run/opengl-driver/` still doesn't exist and wayland / hyprland still don't start.
