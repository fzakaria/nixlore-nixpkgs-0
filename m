From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] vmTools: add in 9 RHEL-adjacent distros, upgrade Debian/Ubuntu
Date: Thu, 18 Dec 2025 22:06:24 +0000
Message-ID: <471901.rc2632796575@nixpkgs.nixlore.dev>
In-Reply-To: <471901.patch.63df4c802040@nixpkgs.nixlore.dev>
References: <471901@nixpkgs.nixlore.dev> <471901.patch.63df4c802040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471901#discussion_r2632796575
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
> @@ -985,25 +1014,287 @@ rec {
> [...]
> +    };
> +
> +    oracle9x86_64 = {
> +      name = "oracle-9-x86_64";
> +      fullName = "Oracle Linux 9 (x86_64)";
> +      packagesLists = [
> +        (fetchurl {
> +          url = "https://yum.oracle.com/repo/OracleLinux/OL9/baseos/latest/x86_64/repodata/edda5aa6dc1ad233cd5fe29838e535ef959cd291be343844e127e29c290f93ca-primary.xml.gz";

also short-lived. i believe you can use the dot-releases though, e.g. <https://yum.oracle.com/repo/OracleLinux/OL9/7/baseos/base/x86_64/repodata/>. Oracle seems to do a good job keeping those around, e.g. [6.1 from 2013](https://yum.oracle.com/repo/OracleLinux/OL6/1/base/x86_64/repodata/) is still up.
