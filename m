From: "untio11" <untio11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pulumi: 3.192.0 -> 3.253.0
Date: Mon, 29 Jun 2026 15:20:38 +0000
Message-ID: <536699.rc3492787658@nixpkgs.nixlore.dev>
In-Reply-To: <536699.patch.00b024aca8b2@nixpkgs.nixlore.dev>
References: <536699@nixpkgs.nixlore.dev> <536699.patch.00b024aca8b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536699#discussion_r3492787658
X-GitHub-Login: untio11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-go/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-go/package.nix
> @@ -20,7 +20,9 @@ buildGoModule (finalAttrs: {
>    checkFlags = [
>      "-skip=^${
>        lib.concatStringsSep "$|^" [
> -        "TestLanguage"
> +        "TestLanguagePublished"
> +        "TestLanguageLocal"
> +        "TestLanguageExtraTypes"

`TestLanguage` got demoted into a helper that's called by the three new `TestLangue*` tests in https://github.com/pulumi/pulumi/pull/23512.
