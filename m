From: "joostn" <joostn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonic-visualiser: 4.5.1 -> 5.2.1
Date: Sat, 07 Mar 2026 15:53:01 +0000
Message-ID: <475971.rc2899925557@nixpkgs.nixlore.dev>
In-Reply-To: <475971.rc2897549288@nixpkgs.nixlore.dev>
References: <475971@nixpkgs.nixlore.dev> <475971.rc2897549288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475971#discussion_r2899925557
X-GitHub-Login: joostn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sonic-visualiser/package.nix b/pkgs/by-name/so/sonic-visualiser/package.nix
> @@ -29,53 +27,55 @@
> [...]
>    pname = "sonic-visualiser";
> -  version = "4.5.1";
> +  version = "5.2.1";
>  
>    src = fetchurl {
> -    url = "https://code.soundsoftware.ac.uk/attachments/download/2841/sonic-visualiser-${finalAttrs.version}.tar.gz";
> -    hash = "sha256-WauIaCWQs739IwJIorDCNymH//navxsbHUCVAUYl7+k=";
> +    url = "https://github.com/sonic-visualiser/sonic-visualiser/releases/download/sv_v${finalAttrs.version}/sonic-visualiser-${finalAttrs.version}.tar.gz";

Hi, thanks for reviewing. fetchFromGithub will not work, as this would download the git source tree without external dependencies. The above fetchurl fetches a tar.gz file published by the upstream maintainers which contains the source tree plus its third party libraries.

Building from the github source tree requires running [repoint](https://github.com/sonic-visualiser/sonic-visualiser/blob/default/repoint) , which fetches these dependencies:
https://github.com/sonic-visualiser/sonic-visualiser/blob/default/repoint-project.json
