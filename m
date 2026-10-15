From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.licenses.helpers: handle string and list licenses correctly
Date: Thu, 15 Oct 2026 12:47:56 +0000
Message-ID: <574361.rc4283130667@nixpkgs.nixlore.dev>
In-Reply-To: <574361.rc4282659628@nixpkgs.nixlore.dev>
References: <574361@nixpkgs.nixlore.dev> <574361.rc4282659628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574361#discussion_r4283130667
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses/helpers.nix b/lib/licenses/helpers.nix
> @@ -211,16 +230,18 @@ rec {
>          x:
>          if x.licenseType == "compound" || x.licenseType == "exception" then "(${toSPDX x})" else toSPDX x;
>      in
> -    if license.licenseType == "simple" then
> -      license.spdxId or "LicenseRef-nixos-${license.shortName}"
> +    if isList license then
> +      lib.concatMapStringsSep " AND " (x: mkBracket x) license

spdx expressions don't have the concept of lists and licenses need to be separated by either `AND`, `OR` or `WITH`, and thus I went with `AND` as the separator as that is the closest to how we treat license lists in nixpkgs.
