From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: make shared directory writeback caching opt-in
Date: Fri, 20 Nov 2026 18:45:36 +0000
Message-ID: <573600.rc4646364118@nixpkgs.nixlore.dev>
In-Reply-To: <573600.patch.8fa4304e3093@nixpkgs.nixlore.dev>
References: <573600@nixpkgs.nixlore.dev> <573600.patch.8fa4304e3093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573600#discussion_r4646364118
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -594,6 +601,17 @@ in
> [...]
> +            description = ''
> +              Whether to enable writeback caching for a writable directory.
> +
> +              This speeds up writes from the guest, but makes the guest ignore changes to file size and modification time made on the host.
> +              Only enable it if the guest is the only one writing to the directory.
> +
> +              Effective on Linux hosts only.
> +              Ignored when using VirtFS (9P) (the default on non-Linux hosts).

This is not just the default, virtiofsd is only supported on Linux.
