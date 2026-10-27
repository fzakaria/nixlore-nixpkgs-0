From: "hz2" <hz2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tenstorrent: add hugepages and iommuPassthrough options
Date: Tue, 27 Oct 2026 17:45:42 +0000
Message-ID: <579733.patch.8d356af85f8d@nixpkgs.nixlore.dev>
In-Reply-To: <579733@nixpkgs.nixlore.dev>
References: <579733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579733/commits/8d356af85f8d5999eef2cf9f31b740588b6f3bcd
X-GitHub-Login: hz2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261027174542.XVSBY2fOgOEv_UyHpyfdQC88P-OTtefBjDKqxRMeYGE@z>

Allocate 1 GiB hugepages at boot and mount them at /dev/hugepages-1G, mirroring
the tenstorrent-hugepages.service and dev-hugepages-1G.mount units that upstream's
tenstorrent-tools package installs. hugepages.count sets upstream's override,
passed as a store file. iommuPassthrough adds iommu=pt, which that package's
postinst sets.

Add a VM test covering the module without a card present.
---
[nixlore: this commit changes 55258 files, too many to show as a patch.]

The whole patch: https://github.com/NixOS/nixpkgs/commit/8d356af85f8d5999eef2cf9f31b740588b6f3bcd.patch
