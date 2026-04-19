From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubberband: fix build with libc++ 21
Date: Sun, 19 Apr 2026 14:26:06 +0000
Message-ID: <511400.rc3106976024@nixpkgs.nixlore.dev>
In-Reply-To: <511400.patch.2eea5c7f73f2@nixpkgs.nixlore.dev>
References: <511400@nixpkgs.nixlore.dev> <511400.patch.2eea5c7f73f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511400#discussion_r3106976024
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rubberband/package.nix b/pkgs/by-name/ru/rubberband/package.nix
> @@ -23,6 +23,12 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-rwUDE+5jvBizWy4GTl3OBbJ2qvbRqiuKgs7R/i+AKOk=";
>    };
>  
> +  patches = [
> +    # Fix missing size_t definition when building with libc++ 21.
> +    # Source: https://github.com/breakfastquay/rubberband/pull/126
> +    ./0001-Fix-an-error-with-libcxx-21.patch
> +  ];

Would it be good IMO to do a fetchPatch or a fetchPatch2 (if you can) instead considering it changes one line in the pr?
