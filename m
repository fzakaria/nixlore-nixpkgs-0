From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimal-bootstrap: Prepare late-stage packages for cross-compilation
Date: Wed, 08 Apr 2026 16:39:23 +0000
Message-ID: <507836.rc3052815468@nixpkgs.nixlore.dev>
In-Reply-To: <507836.patch.745f12467cb3@nixpkgs.nixlore.dev>
References: <507836@nixpkgs.nixlore.dev> <507836.patch.745f12467cb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507836#discussion_r3052815468
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/bash/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/bash/static.nix
> @@ -25,14 +25,17 @@ let
>      url = "mirror://gnu/bash/bash-${version}.tar.gz";
>      sha256 = "sha256-DVzYaWX4aaJs9k9Lcb57lvkKO6iz104n6OnZ1VUPMbo=";
>    };
> +
> +  binutilsTargetPrefix = lib.optionalString (
> +    hostPlatform.config != buildPlatform.config
> +  ) "${hostPlatform.config}-";

N.B. At some point we should probably just always prefix.
