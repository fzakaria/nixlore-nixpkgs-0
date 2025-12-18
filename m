From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] vmTools: add in 9 RHEL-adjacent distros, upgrade Debian/Ubuntu
Date: Thu, 18 Dec 2025 22:30:23 +0000
Message-ID: <471901.rc2632849888@nixpkgs.nixlore.dev>
In-Reply-To: <471901.patch.63df4c802040@nixpkgs.nixlore.dev>
References: <471901@nixpkgs.nixlore.dev> <471901.patch.63df4c802040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471901#discussion_r2632849888
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
> @@ -985,25 +1014,287 @@ rec {
> [...]
> +      unifiedSystemDir = true;
> +    };
> +
> +    amazon2023x86_64 = {
> +      name = "amazon-2023-x86_64";
> +      fullName = "Amazon Linux 2023 (x86_64)";
> +      packagesList = fetchurl {
> +        url = "https://cdn.amazonlinux.com/al2023/core/guids/6fa961924efb4835a7e8de43c89726dca28a5cf5906f891262d8f78a31ea3aaf/x86_64/repodata/primary.xml.gz";

Amazon _does_ appear to keep these URLs available (e.g. [primary.xml.gz from 2023-12-15](https://cdn.amazonlinux.com/al2023/core/guids/acd4f7b747733242014139897728fee96ba01d19e4d8149dc9a6a0183ce2fefc/x86_64/repodata/primary.xml.gz), [xz from 2018](https://cdn.amazonlinux.com/2/core/2.0/SRPMS/a88b1d476bb977d660ebbc5023fc02440be6065bb71b453dd015110a37d5c1f1/../../../../../blobstore/bcb9c095602e8f3c64b34b19a8487a9b3dffb2160c8a01d81303eb8201bf2069/xz-5.2.2-1.amzn2.0.2.src.rpm)), but because it's guids and they don't allow listing the directory, knowing how to bump this URL is non-trivial.

could you leave a code comment linking to a releases page or something else by which future maintainers could know how to update this URL?
