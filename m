From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.licenses.helpers: handle string and list licenses correctly
Date: Thu, 15 Oct 2026 12:00:37 +0000
Message-ID: <574361.rc4282681053@nixpkgs.nixlore.dev>
In-Reply-To: <574361.patch.f132ef03a021@nixpkgs.nixlore.dev>
References: <574361@nixpkgs.nixlore.dev> <574361.patch.f132ef03a021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574361#discussion_r4282681053
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses/helpers.nix b/lib/licenses/helpers.nix
> @@ -61,7 +74,10 @@ rec {
>        evaluateComplexProperty = handleComplexProperty (evaluateProperty predicate permissive) AND OR;
>      in
>      license:
> -    if license.licenseType == "simple" then predicate license else evaluateComplexProperty license;
> +    if isAttrs license && license.licenseType == "simple" then

Again, save the isAttrs.
