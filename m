From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] siyuan: support darwin
Date: Mon, 18 May 2026 13:18:31 +0000
Message-ID: <521546.rc3259198692@nixpkgs.nixlore.dev>
In-Reply-To: <521546.rc3258944491@nixpkgs.nixlore.dev>
References: <521546@nixpkgs.nixlore.dev> <521546.rc3258944491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521546#discussion_r3259198692
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/siyuan/package.nix b/pkgs/by-name/si/siyuan/package.nix
> @@ -114,26 +117,53 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  ''
> +  + lib.optionalString isDarwin ''
> +    electronBuilderArgs+=(
> +      -c.mac.identity=null
> +      -c.mac.provisioningProfile=null
> +      -c.mac.entitlements=null
> +      -c.mac.entitlementsInherit=null
> +      -c.mac.hardenedRuntime=false

Yes it works, i set them all because these appeared in the `electron-builder-darwin.yml` before
