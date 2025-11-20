From: "Tom94" <Tom94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-container-toolkit: wait for all device nodes to be present
Date: Thu, 20 Nov 2025 10:00:35 +0000
Message-ID: <452645.c3556989479@nixpkgs.nixlore.dev>
In-Reply-To: <452645@nixpkgs.nixlore.dev>
References: <452645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452645#issuecomment-3556989479
X-GitHub-Login: Tom94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm afraid I don't have the cycles right now to troubleshoot in sufficient detail where I'd feel comfortable opening an issue and providing detailed steps for reproduction, sorry. :/

Maybe as an additional datapoint: I no longer believe that launching the compositor is what triggers `/dev/nvidiaN` to get created -- I tried using cube+regreet (Wayland-based login manager that should have triggered the driver to init) instead of logging in via the tty. But cube refused to start until the CDI service had failed (with various EGL/DRM errors, suggesting the NVIDIA driver wasn't initialized yet). Once the CDI service had failed due to timeout, cube started fine.

All that said, removing `ExecStartPre` and reintroducing `after = [ "systemd-udev-settle.service" ];` in my nix config is enough to fix all cases on my end. (CDI works then.)
