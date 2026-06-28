From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildFHSEnv, appimageTools: support finalAttrs
Date: Sun, 28 Jun 2026 10:21:25 +0000
Message-ID: <498806.rc3487715233@nixpkgs.nixlore.dev>
In-Reply-To: <498806.rc3487604780@nixpkgs.nixlore.dev>
References: <498806@nixpkgs.nixlore.dev> <498806.rc3487604780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498806#discussion_r3487715233
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
> @@ -11,342 +11,345 @@
> [...]
> +        optionalString
> +        splitString
> +        ;
>  
> -  # The splicing code does not handle `pkgsi686Linux` well, so we have to be
> -  # explicit about which package set it's coming from.
> -  inherit (pkgsHostTarget) pkgsi686Linux;
> +      inherit (lib.attrsets) removeAttrs;

sorry about my bad wording, what i mean is ` inherit (lib.attrsets) removeAttrs;`

can be merged into the `inherit (lib) ...` a few lines above because its exported at toplevel
