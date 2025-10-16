From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nvidia-container-toolkit: CDI generator may run before NVIDIA driver is loaded
Date: Thu, 16 Oct 2025 16:57:23 +0000
Message-ID: <451912.c3411787959@nixpkgs.nixlore.dev>
In-Reply-To: <451912@nixpkgs.nixlore.dev>
References: <451912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451912#issuecomment-3411787959
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@taha-yassine @ConnorBaker 

Although I'm still working on it, I have created https://github.com/NixOS/nixpkgs/pull/452645. As an example, in my homelab I started testing it with https://github.com/ereslibre/homelab/compare/nvidia-cdi-generator-wait-for-devices.

Instead of messing with udev which is always problematic with nvidia devices, I just wait for the existence of `/dev/nvidia0`, or whatever the user wants to wait for.

If you have ideas on how to make this smarter I'd be glad to know, but in the meantime we can have a way to properly wait for nodes to exist, and in general I would not expect GPU's to be a very dynamic setting on a system, although I might be wrong of course.

Let me know what you think!
