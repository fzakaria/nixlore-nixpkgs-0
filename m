From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmpi: 5.0.6 -> 5.0.8
Date: Sun, 07 Sep 2025 13:17:30 +0000
Message-ID: <439841.c3263770353@nixpkgs.nixlore.dev>
In-Reply-To: <439841@nixpkgs.nixlore.dev>
References: <439841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439841#issuecomment-3263770353
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

env.SOURCE_DATE_EPOCH is not needed.
There is a hook in stdenv that set SOURCE_DATE_EPOCH https://github.com/NixOS/nixpkgs/blob/1d3f4d1e2cccbb49f800403e66ab4e0b660fea80/pkgs/build-support/setup-hooks/set-source-date-epoch-to-latest.sh#L15-L28

This hook should ensure the reproduciblity.

By checking the exisiting ompi-info via
```
> ompi_info |grep Built
Built by: nixbld
Built on: Fri Nov 15 14:30:08 UTC 2024
Built host: localhost
```
we can see the build time is set to when openmpi-5.0.6 was released.

Also env.HOSTNAME is not needed, build host will remain localhost after deleting this env.
