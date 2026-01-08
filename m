From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopeed: fix libgopeed
Date: Thu, 08 Jan 2026 18:16:38 +0000
Message-ID: <476420.rc2673387296@nixpkgs.nixlore.dev>
In-Reply-To: <476420.patch.d6e2f76cc060@nixpkgs.nixlore.dev>
References: <476420@nixpkgs.nixlore.dev> <476420.patch.d6e2f76cc060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476420#discussion_r2673387296
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gopeed/package.nix b/pkgs/by-name/go/gopeed/package.nix
> @@ -31,6 +31,12 @@ let
>  
>      vendorHash = "sha256-rIj4T+NEqWla6/+ofosTwagL4/VMovDp1NEYMuzbOrQ=";
>  
> +    # Fix C23 compat
> +    preBuild = ''
> +      chmod -R +w vendor/
> +      find vendor -name "utp_types.h" -exec sed -i '/typedef uint8 bool;/d' {} +

I don't like this being that generic. Does this affect more than a few files? If not please hardcore the paths and use substituteInPlace so that we notice when this no longer matches
