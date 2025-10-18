From: "taha-yassine" <taha-yassine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nvidia-container-toolkit: CDI generator may run before NVIDIA driver is loaded
Date: Sat, 18 Oct 2025 11:39:26 +0000
Message-ID: <451912.c3418307042@nixpkgs.nixlore.dev>
In-Reply-To: <451912@nixpkgs.nixlore.dev>
References: <451912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451912#issuecomment-3418307042
X-GitHub-Login: taha-yassine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @ereslibre!
 
> If you have ideas on how to make this smarter I'd be glad to know, but in the meantime we can have a way to properly wait for nodes to exist, and in general I would not expect GPU's to be a very dynamic setting on a system, although I might be wrong of course.

I just realized I hadn’t shared an important detail earlier. In my case, the NVIDIA GPU is an eGPU. The issue only happens when I hot-plug it AFTER the system has already started, which makes sense. When I boot the system with the eGPU already connected, everything works fine.

> Although I'm still working on it, I have created https://github.com/NixOS/nixpkgs/pull/452645. As an example, in my homelab I started testing it with https://github.com/ereslibre/homelab/compare/nvidia-cdi-generator-wait-for-devices.

I tried this patch and added `hardware.nvidia-container-toolkit.waitForDevices = [ "/dev/nvidia0" ];` to my config. However, when I start the system without the eGPU plugged in, the Docker daemon does not start at all.

I understand this use case is a bit of an edge case and likely more complex to handle properly. Unfortunately, I am not sure what the best approach would be here, but I hope this context helps clarify the behavior.
