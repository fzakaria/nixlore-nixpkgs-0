From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gophernotes: 0.7.5 -> 0.7.5-unstable-2023-11-03, fixes current breakage
Date: Tue, 01 Sep 2026 07:31:55 +0000
Message-ID: <558609.rc3901779203@nixpkgs.nixlore.dev>
In-Reply-To: <558609.rc3900635861@nixpkgs.nixlore.dev>
References: <558609@nixpkgs.nixlore.dev> <558609.rc3900635861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558609#discussion_r3901779203
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gophernotes/package.nix b/pkgs/by-name/go/gophernotes/package.nix
> @@ -2,20 +2,34 @@
> [...]
>    };
>  
> -  vendorHash = "sha256-iIBqx52fD12R+7MSjQNihMYYtZ9vPAdJndOG4YJVhy4=";
> +  patches = [
> +    # The pinned gomacro predates generics, so the kernel panics with
> +    # "Converter.Type(): unsupported types.Type: *types.TypeParam" as soon as it starts.
> +    # https://github.com/gopherdata/gophernotes/pull/268
> +    (fetchpatch {

Thanks @h7x4! How does it look now?
