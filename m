From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amnezia-vpn: rework premium
Date: Fri, 08 May 2026 18:09:39 +0000
Message-ID: <518110.rc3210515161@nixpkgs.nixlore.dev>
In-Reply-To: <518110.patch.fc35ff6c8566@nixpkgs.nixlore.dev>
References: <518110@nixpkgs.nixlore.dev> <518110.patch.fc35ff6c8566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518110#discussion_r3210515161
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amnezia-vpn/package.nix b/pkgs/by-name/am/amnezia-vpn/package.nix
> @@ -135,7 +141,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    preConfigure = ''
> -    source ${amneziaPremiumConfig}
> +    export DEV_AGW_PUBLIC_KEY="${dev-agw-public-key}"
> +    export DEV_AGW_ENDPOINT="${dev-agw-endpoint}"
> +    export DEV_S3_ENDPOINT="${dev-s3-endpoint}"
> +    export PROD_AGW_PUBLIC_KEY="${prod-agw-public-key}"
> +    export PROD_S3_ENDPOINT="${prod-s3-endpoint}"
>    '';

are these baked into the output? if so please document so, and what they are needed for
