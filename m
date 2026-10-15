From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.licenses.helpers: handle string and list licenses correctly
Date: Thu, 15 Oct 2026 13:08:52 +0000
Message-ID: <574361.rc4283339628@nixpkgs.nixlore.dev>
In-Reply-To: <574361.rc4282659628@nixpkgs.nixlore.dev>
References: <574361@nixpkgs.nixlore.dev> <574361.rc4282659628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574361#discussion_r4283339628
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

Ahh, ops 🤦
