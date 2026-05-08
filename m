From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openldap: skip flaky syncreplication tests
Date: Fri, 08 May 2026 16:08:59 +0000
Message-ID: <515956.rc3209876864@nixpkgs.nixlore.dev>
In-Reply-To: <515956.patch.63147b12a583@nixpkgs.nixlore.dev>
References: <515956@nixpkgs.nixlore.dev> <515956.patch.63147b12a583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515956#discussion_r3209876864
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openldap/package.nix b/pkgs/by-name/op/openldap/package.nix
> @@ -122,6 +122,8 @@ stdenv.mkDerivation (finalAttrs: {
>      # https://bugs.openldap.org/show_bug.cgi?id=8623
>      rm -f tests/scripts/test022-ppolicy
>  
> +    rm -f tests/scripts/test*-sync*

```suggestion
    # Timing sensitive and fail often, especially on cross
    rm -f tests/scripts/test*-sync*
```

@7c6f434c do you want to apply this and we than merge this PR?
