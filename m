From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] vmTools: add in 9 RHEL-adjacent distros, upgrade Debian/Ubuntu
Date: Sat, 20 Dec 2025 02:50:27 +0000
Message-ID: <471901.rc2636729404@nixpkgs.nixlore.dev>
In-Reply-To: <471901.rc2632768555@nixpkgs.nixlore.dev>
References: <471901@nixpkgs.nixlore.dev> <471901.rc2632768555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471901#discussion_r2636729404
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

I couldn't find much information about these URLs, except that the [CentOS mirroring instructions](https://www.centos.org/download/mirrors/) include `rsync --delete-after` and the one [archived directory listing](https://web.archive.org/web/20221209200227/http://mirror.stream.centos.org/9-stream/BaseOS/x86_64/os/repodata/) shows a `primary.xml.gz` file that does not exist today.

unless you've seen something to indicate otherwise i don't think these URLs are reliable.
