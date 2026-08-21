From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ceph: 20.2.3 -> 20.2.4
Date: Fri, 21 Aug 2026 04:15:50 +0000
Message-ID: <554686.rc3827213860@nixpkgs.nixlore.dev>
In-Reply-To: <554686.patch.448f065e45fb@nixpkgs.nixlore.dev>
References: <554686@nixpkgs.nixlore.dev> <554686.patch.448f065e45fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554686#discussion_r3827213860
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ceph-multi-node-bluestore.nix b/nixos/tests/ceph-multi-node-bluestore.nix
> @@ -297,16 +294,44 @@ let
>          "sudo -u ceph ceph-authtool --create-keyring /tmp/ceph.mon.keyring --gen-key -n mon. --cap mon 'allow *'",
>          "sudo -u ceph ceph-authtool --create-keyring /etc/ceph/ceph.client.admin.keyring --gen-key -n client.admin --cap mon 'allow *' --cap osd 'allow *' --cap mds 'allow *' --cap mgr 'allow *'",
>          "sudo -u ceph ceph-authtool /tmp/ceph.mon.keyring --import-keyring /etc/ceph/ceph.client.admin.keyring",
> -        "monmaptool --create --add ${cfg.monA.name} ${cfg.monA.ip} --fsid ${cfg.clusterId} /tmp/monmap",
> +        # Create the monmap with both a msgr2 (v2) and a legacy (v1) address.

Personally I don't think there's much benefit to actually testing the old v1 protocol. v2 has been around for quite a few major releases now. Personally I rely on the transport encryption (`ms_{cluster,client}_mode=secure`) heavily, and I don't think v1 even has that, so I haven't touched it in.… ever actually.
