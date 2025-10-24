From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdePackages.libquotient: 0.9.1 -> 0.9.5; fix use by library consumers
Date: Fri, 24 Oct 2025 17:44:05 +0000
Message-ID: <455083.rc2461418593@nixpkgs.nixlore.dev>
In-Reply-To: <455083.rc2459018560@nixpkgs.nixlore.dev>
References: <455083@nixpkgs.nixlore.dev> <455083.rc2459018560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455083#discussion_r2461418593
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libquotient/default.nix b/pkgs/development/libraries/libquotient/default.nix
> @@ -23,9 +24,16 @@ stdenv.mkDerivation rec {
> [...]
>      rev = version;
> -    hash = "sha256-R9ms3sYGdHaYKUMnZyBjw5KCik05k93vlvXMRtAXh5Y=";
> +    hash = "sha256-wdIE5LI4l3WUvpGfoJBL8sjBl2k8NfZTh9CjfJc9FIA=";
>    };
>  
> +  patches = [
> +    (fetchpatch2 {
> +      url = "https://github.com/quotient-im/libQuotient/pull/932.patch";

It is explicitly documented towards the end of https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#fetching-patches that only stable URLs should be used, and open pull requests are not. It it of course possible that old instances of this issue exist, but this should not be an excuse to add more of it.
