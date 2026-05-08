From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openldap: skip flaky syncreplication tests
Date: Fri, 08 May 2026 19:10:36 +0000
Message-ID: <515956.rc3210793701@nixpkgs.nixlore.dev>
In-Reply-To: <515956.rc3209876864@nixpkgs.nixlore.dev>
References: <515956@nixpkgs.nixlore.dev> <515956.rc3209876864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515956#discussion_r3210793701
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openldap/package.nix b/pkgs/by-name/op/openldap/package.nix
> @@ -122,6 +122,8 @@ stdenv.mkDerivation (finalAttrs: {
>      # https://bugs.openldap.org/show_bug.cgi?id=8623
>      rm -f tests/scripts/test022-ppolicy
>  
> +    rm -f tests/scripts/test*-sync*

But i686-linux is not really cross, and there are some nominally timing-sensitive tests that work fine; I am not sure this comment adds reliable information
