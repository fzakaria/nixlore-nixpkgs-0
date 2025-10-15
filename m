From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nvidia-container-toolkit: CDI generator may run before NVIDIA driver is loaded
Date: Wed, 15 Oct 2025 06:57:27 +0000
Message-ID: <451912.c3404865069@nixpkgs.nixlore.dev>
In-Reply-To: <451912@nixpkgs.nixlore.dev>
References: <451912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451912#issuecomment-3404865069
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ereslibre this might be what’s needed: https://github.com/anduril/jetpack-nixos/blob/master/modules/default.nix#L560-L580

EDIT: As you noted, it’s race condition. I also don’t know that those changes would fix everything — not sure how difficult it would be to create proper udev rules for every NVIDIA device known to be used by a container and wait for them.
