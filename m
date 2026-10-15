From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.licenses.helpers: handle string and list licenses correctly
Date: Thu, 15 Oct 2026 12:02:10 +0000
Message-ID: <574361.rc4282695915@nixpkgs.nixlore.dev>
In-Reply-To: <574361.patch.f132ef03a021@nixpkgs.nixlore.dev>
References: <574361@nixpkgs.nixlore.dev> <574361.patch.f132ef03a021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574361#discussion_r4282695915
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses/helpers.nix b/lib/licenses/helpers.nix
> @@ -6,10 +6,23 @@ let
> [...]
> +  inherit (lib.licenses) mkLicense;
> +
>    handleComplexProperty =
>      evaluateSubProperty: AND: OR: license:
> -    if license.licenseType == "compound" then
> +    if isList license then
> +      AND evaluateSubProperty license
> +    else if isString license then

Can we keep the comment about deprecating this and the previous implementation?
