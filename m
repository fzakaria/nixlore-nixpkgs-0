From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: fix config file name
Date: Sat, 23 May 2026 17:20:24 +0000
Message-ID: <523046.c4526056550@nixpkgs.nixlore.dev>
In-Reply-To: <523046@nixpkgs.nixlore.dev>
References: <523046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523046#issuecomment-4526056550
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. The default cluster name is `ceph` (both for Ceph and NixOS).
1. The NixOS module does not support multiple clusters.
1. The [default configuration file used by Ceph tools](https://docs.ceph.com/en/latest/man/8/ceph/#cmdoption-ceph-c) is */etc/ceph/ceph.conf*.

While this change would make it possible to use a single cluster with a cluster name that is not equal to `ceph` from NixOS (and to be clear; I don't *mind* this getting merged), however I am *hesitant* given the [following deprecation statement from the official documentation](https://docs.ceph.com/en/tentacle/rados/configuration/common/#naming-clusters-deprecated) (emphasis theirs):

> Custom cluster names are now considered deprecated and the ability to deploy them has already been removed from some tools, although existing custom-name deployments continue to operate. The ability to run and manage clusters with custom names might be progressively removed by future Ceph releases, so **it is strongly recommended to deploy all new clusters with the default name “ceph”.**

For context, this has been part of the official documentation since Ceph *Pacific*, and the prior version *Octopus* went EoL in 2022.
