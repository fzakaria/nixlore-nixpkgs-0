From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ceph: Module 'cephadm' has failed dependency: loading asyncssh library:No module named 'asyncssh'
Date: Sat, 29 Aug 2026 17:54:06 +0000
Message-ID: <557347.c5463957485@nixpkgs.nixlore.dev>
In-Reply-To: <557347@nixpkgs.nixlore.dev>
References: <557347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557347#issuecomment-5463957485
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*cephadm* itself is a tool which manages *systemd* units to run OCI containers via *podman* or *docker*.
Since NixOS does manage units on a read-only filesystem with no persistence layer for runtime units (AFAIK), *cephadm* does not and cannot work by design.

If you intend to run the OCI containers in any other way than via *cephadm*-managed systemd units, you are not using *cephadm* anymore.
NixOS and *cephadm* are, to the best of my knowledge, mutually exclusive.
