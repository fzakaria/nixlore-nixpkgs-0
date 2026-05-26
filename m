From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: PURL fetcher introduction
Date: Tue, 26 May 2026 22:59:38 +0000
Message-ID: <454333.rc3307344206@nixpkgs.nixlore.dev>
In-Reply-To: <454333.rc3307036700@nixpkgs.nixlore.dev>
References: <454333@nixpkgs.nixlore.dev> <454333.rc3307036700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454333#discussion_r3307344206
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jq/jq/package.nix b/pkgs/by-name/jq/jq/package.nix
> @@ -139,5 +139,9 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      platforms = lib.platforms.unix;
>      mainProgram = "jq";
> +    identifiers.purlParts = {
> +      type = "github";
> +      spec = "jqlang/jq@jq-${finalAttrs.version}";
> +    };
>    };
>  })

I think there's some case to be made that the purl to be encoded here should be the purl without the version component (version is optional in the spec and there's some precedence for this in CVE (https://github.com/CVEProject/cve-schema/blob/main/schema/docs/CVE_Record_Format_bundled.json#L449), as long as the version can be reliably determined by the version field. Of course, that _also_ fails if you override just the source...
