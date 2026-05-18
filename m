From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] siyuan: support darwin
Date: Mon, 18 May 2026 12:46:52 +0000
Message-ID: <521546.rc3258993274@nixpkgs.nixlore.dev>
In-Reply-To: <521546.rc3258944491@nixpkgs.nixlore.dev>
References: <521546@nixpkgs.nixlore.dev> <521546.rc3258944491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521546#discussion_r3258993274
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

https://github.com/siyuan-note/siyuan/blob/96dfe0bea4742d6664e941f105a17f35fade4a26/app/electron-builder-darwin.yml#L16

So we should explicitly set these to disable signing. `CSC_IDENTITY_AUTO_DISCOVERY=false` cannot disable this behavior.
