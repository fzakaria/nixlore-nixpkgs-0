From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] vmTools: add in 9 RHEL-adjacent distros, upgrade Debian/Ubuntu
Date: Thu, 18 Dec 2025 22:37:47 +0000
Message-ID: <471901.rc2632863481@nixpkgs.nixlore.dev>
In-Reply-To: <471901.rc2632346590@nixpkgs.nixlore.dev>
References: <471901@nixpkgs.nixlore.dev> <471901.rc2632346590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471901#discussion_r2632863481
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
> @@ -1015,15 +1300,31 @@ rec {
>        fullName = "Ubuntu 22.04 Jammy (amd64)";
>        packagesLists = [
>          (fetchurl {
> -          url = "mirror://ubuntu/dists/jammy/main/binary-amd64/Packages.xz";
> -          sha256 = "sha256-N8tX8VVMv6ccWinun/7hipqMF4K7BWjgh0t/9M6PnBE=";
> +          url = "https://snapshot.ubuntu.com/ubuntu/20251217T000000Z/dists/jammy/main/binary-amd64/Packages.xz";

i can believe that ubuntu 22.04 only ever got one snapshot and that's why every timestamp gives the same data. [snapshots.ubuntu.com](https://snapshot.ubuntu.com/) says it was introduced in 2023-05, and they seem to still be hosting [files for older releases like focal](https://snapshot.ubuntu.com/ubuntu/20230101T000000Z/dists/focal/main/binary-amd64/Packages.xz): these URLs should be fine.
