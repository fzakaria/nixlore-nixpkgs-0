From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Proxmox-LXC container fails to activate
Date: Tue, 09 Jun 2026 14:13:45 +0000
Message-ID: <529888.c4660662222@nixpkgs.nixlore.dev>
In-Reply-To: <529888@nixpkgs.nixlore.dev>
References: <529888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529888#issuecomment-4660662222
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, activation still happens in `$toplevel/init` in containers

https://github.com/NixOS/nixpkgs/blob/4dd6071446fe55bc978ab08c62a3c31c359d2aec/nixos/modules/system/boot/stage-1.nix#L488-L490

https://github.com/NixOS/nixpkgs/blob/4dd6071446fe55bc978ab08c62a3c31c359d2aec/nixos/modules/system/activation/top-level.nix#L15-L31

If these conditions aren't being set right, that might be the issue. But I thought we had those set correctly for LXC.
