From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nvidia-container-toolkit: CDI generator may run before NVIDIA driver is loaded
Date: Wed, 15 Oct 2025 12:56:44 +0000
Message-ID: <451912.c3406309097@nixpkgs.nixlore.dev>
In-Reply-To: <451912@nixpkgs.nixlore.dev>
References: <451912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451912#issuecomment-3406309097
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @ConnorBaker for the pointer! I think I will probably include that changeset partially. I want to check what does `nvidia-ctk cdi generate` expect to see on the filesystem and make the generator script **wait** for those files to be present in the filesystem before calling to `nvidia-ctk cdi generate`.

That, and adding the `Before=` bits on the systemd unit file as in https://github.com/anduril/jetpack-nixos/blob/52bd3344def4a3e01d2a2f92cc306dad61c1246b/modules/default.nix#L577-L580 should be a solid solution.
