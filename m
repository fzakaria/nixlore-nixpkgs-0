From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] vmTools: add in 9 RHEL-adjacent distros, upgrade Debian/Ubuntu
Date: Thu, 18 Dec 2025 21:45:24 +0000
Message-ID: <471901.rc2632745749@nixpkgs.nixlore.dev>
In-Reply-To: <471901.patch.63df4c802040@nixpkgs.nixlore.dev>
References: <471901@nixpkgs.nixlore.dev> <471901.patch.63df4c802040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471901#discussion_r2632745749
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
> @@ -985,25 +1014,287 @@ rec {
> [...]
>  
> -  rpmDistros = { };
> +  rpmDistros = {
> +    fedora42x86_64 = {
> +      name = "fedora-42-x86_64";
> +      fullName = "Fedora 42 (x86_64)";
> +      packagesList = fetchurl {
> +        url = "https://dl.fedoraproject.org/pub/fedora/linux/releases/42/Everything/x86_64/os/repodata/cd483b35df017d68b73a878a392bbf666a43d75db54c386e4720bc369eb5c3a3-primary.xml.zst";

https://dl.fedoraproject.org/pub/fedora/linux/releases/40/

looks like Fedora deletes files from `dl.fedoraproject.org` once the release goes EOL (so e.g. this URL probably has a lifespan < 1yr at this point) -- and moves them to a separate archive location.

interestingly, Fedora 41 is available both on `dl.fedoraproject.org` _and_ on the archive ([here](https://archives.fedoraproject.org/pub/archive/fedora/linux/updates/41)). i haven't compared those directories, but if the archives are a 1-to-1 copy of whatever we're grabbing, maybe we can paper over the instability by just listing both URLs here?
