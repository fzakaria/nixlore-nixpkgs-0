From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/vm: fix race between qemu & virtiofsd
Date: Thu, 12 Mar 2026 06:32:36 +0000
Message-ID: <474637.rc2922579084@nixpkgs.nixlore.dev>
In-Reply-To: <474637.patch.00c3b838fb3e@nixpkgs.nixlore.dev>
References: <474637@nixpkgs.nixlore.dev> <474637.patch.00c3b838fb3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474637#discussion_r2922579084
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
> @@ -296,6 +296,11 @@ rec {
>        # Since we are running in a sandbox already, the difference between seccomp and none is minimal
>        ${pkgs.virtiofsd}/bin/virtiofsd --xattr --socket-path virtio-store.sock --sandbox none --seccomp none --shared-dir "${storeDir}" &
>        ${pkgs.virtiofsd}/bin/virtiofsd --xattr --socket-path virtio-xchg.sock --sandbox none --seccomp none --shared-dir xchg &
> +
> +      # Wait until virtiofsd has created these sockets to avoid race condition.
> +      until [[ -e virtio-store.sock ]]; do sleep 1; done

I might change this to 0.1, 1s is a lot in computer terms.
