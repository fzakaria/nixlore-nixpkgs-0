From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: make shared directory writeback caching opt-in
Date: Fri, 20 Nov 2026 18:59:03 +0000
Message-ID: <573600.rc4646489347@nixpkgs.nixlore.dev>
In-Reply-To: <573600.patch.8fa4304e3093@nixpkgs.nixlore.dev>
References: <573600@nixpkgs.nixlore.dev> <573600.patch.8fa4304e3093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573600#discussion_r4646489347
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -594,6 +601,17 @@ in
>            options.writable = lib.mkEnableOption "" // {
>              description = "Whether the directory is writable on the host and guest.";
>            };
> +          options.writeback = lib.mkEnableOption "" // {
> +            description = ''
> +              Whether to enable writeback caching for a writable directory.
> +
> +              This speeds up writes from the guest, but makes the guest ignore changes to file size and modification time made on the host.

I'm not sure if this is fully correct. To quote the virtiofsd sources:

        // When writeback caching is enabled the kernel is responsible for handling `O_APPEND`.
        // However, this breaks atomicity as the file may have changed on disk, invalidating the
        // cached copy of the data in the kernel and the offset that the kernel thinks is the end of
        // the file.

(gitlab seems to have messed up their rate limiting right now so I can't link to it, sorry)
