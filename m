From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ceph: 20.2.3 -> 20.2.4
Date: Fri, 21 Aug 2026 04:12:18 +0000
Message-ID: <554686.rc3827197071@nixpkgs.nixlore.dev>
In-Reply-To: <554686.patch.448f065e45fb@nixpkgs.nixlore.dev>
References: <554686@nixpkgs.nixlore.dev> <554686.patch.448f065e45fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554686#discussion_r3827197071
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ceph-multi-node-bluestore.nix b/nixos/tests/ceph-multi-node-bluestore.nix
> @@ -451,19 +473,44 @@ let
> [...]
> +    # https://docs.ceph.com/en/tentacle/rados/configuration/auth-config-ref/#cephx-upgrade),
> +    # but `ceph.ko`/`libceph.ko` ship with the kernel rather than with Ceph, so
> +    # that is not something a Ceph version bump can provide.
> +    # Until the kernel supports 32-byte secrets, give *only* this client a key
> +    # with the legacy `aes` cipher (permitted via `--auth-allowed-ciphers`
> +    # above). Once `libceph` copes with `aes256k`, drop `--key-type=aes`, the
> +    # extra cipher in the monmap and the health mute below, and let the kernel
> +    # client use `client.admin` like the FUSE client does.

I think you can shorten this entire comment down to "aes256k requires Linux kernel 7.0 or higher".
