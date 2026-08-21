From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ceph: 20.2.3 -> 20.2.4
Date: Fri, 21 Aug 2026 04:17:15 +0000
Message-ID: <554686.rc3827222130@nixpkgs.nixlore.dev>
In-Reply-To: <554686.patch.448f065e45fb@nixpkgs.nixlore.dev>
References: <554686@nixpkgs.nixlore.dev> <554686.patch.448f065e45fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554686#discussion_r3827222130
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ceph-multi-node-bluestore.nix b/nixos/tests/ceph-multi-node-bluestore.nix
> @@ -297,16 +294,44 @@ let
> [...]
> +        #
> +        # For the CephFS variant, `--auth-allowed-ciphers` additionally permits
> +        # the legacy `aes` cipher next to the default `aes256k`, which is
> +        # required by the in-kernel CephFS client; see the `client.kclient`
> +        # credential. Daemons still use `aes256k`: only that one client key is
> +        # `aes`, and only in that variant.
> +        # TODO: Switch this to the safer `aes256k` once our kernel supports that.
> +        "monmaptool --create --addv ${cfg.monA.name} '[v2:${cfg.monA.ip}:3300,v1:${cfg.monA.ip}:6789]'${lib.optionalString withCephfs " --auth-allowed-ciphers=aes,aes256k"} --fsid ${cfg.clusterId} /tmp/monmap",

We might want to set `auth_preferred_cipher`. Not sure which value, but we should at least make sure that we know which value is used in the tests (i.e. which the default keytype is for generating/rotating keys).
