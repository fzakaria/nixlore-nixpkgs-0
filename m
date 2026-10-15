From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.licenses.helpers: handle string and list licenses correctly
Date: Thu, 15 Oct 2026 12:00:08 +0000
Message-ID: <574361.rc4282676440@nixpkgs.nixlore.dev>
In-Reply-To: <574361.patch.f132ef03a021@nixpkgs.nixlore.dev>
References: <574361@nixpkgs.nixlore.dev> <574361.patch.f132ef03a021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574361#discussion_r4282676440
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses/helpers.nix b/lib/licenses/helpers.nix
> @@ -101,7 +117,10 @@ rec {
>        evaluateComplexProperty = handleComplexProperty (evaluateNamedProperty name permissive) AND OR;
>      in
>      license:
> -    if license.licenseType == "simple" then license.${name} else evaluateComplexProperty license;
> +    if isAttrs license && license.licenseType == "simple" then

Nit - save the isAttrs and ise `license.licenseType or null == "simple"`.
