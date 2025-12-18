From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] vmTools: add in 9 RHEL-adjacent distros, upgrade Debian/Ubuntu
Date: Thu, 18 Dec 2025 21:54:46 +0000
Message-ID: <471901.rc2632768555@nixpkgs.nixlore.dev>
In-Reply-To: <471901.patch.63df4c802040@nixpkgs.nixlore.dev>
References: <471901@nixpkgs.nixlore.dev> <471901.patch.63df4c802040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471901#discussion_r2632768555
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
> @@ -985,25 +1014,287 @@ rec {
> [...]
> +    };
> +
> +    centosStream9x86_64 = {
> +      name = "centos-stream-9-x86_64";
> +      fullName = "CentOS Stream 9 (x86_64)";
> +      packagesLists = [
> +        (fetchurl {
> +          url = "https://mirror.stream.centos.org/9-stream/BaseOS/x86_64/os/repodata/737e7bb91d5464e0cc258ff5ae5070a00d682c39fc2de0b9b55df671022ba732-primary.xml.gz";

neither CentOSStream 9/10 URL looks to be reliable either. the mirror has an [index](https://mirror.stream.centos.org/fullfiletimelist), and nothing stream-9 related in that index is older than dec 15th so i doubt this is the place we would find anything stable enough to fetch from.
