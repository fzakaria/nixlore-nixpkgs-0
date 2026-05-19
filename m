From: "crueter" <crueter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] eden: 0.1.1 -> 0.2.0
Date: Tue, 19 May 2026 21:59:34 +0000
Message-ID: <501957.rc3269901362@nixpkgs.nixlore.dev>
In-Reply-To: <501957.rc3249281293@nixpkgs.nixlore.dev>
References: <501957@nixpkgs.nixlore.dev> <501957.rc3249281293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501957#discussion_r3269901362
X-GitHub-Login: crueter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/eden/package.nix b/pkgs/by-name/ed/eden/package.nix
> @@ -54,52 +52,35 @@ let
> [...]
> +    hash = "sha256-Q/tJP6AHAtW9AXn9G+8dF4oTlKDfNHN4cuTKXtYq0T8=";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      # httplib uses `SameMinorVersion` compatibility for its CMake files which
> +      # makes it reject the nixpkgs version which is newer
> +      name = "revert-httplib-version-specification.patch";

Turns out this *was* a legit issue, CPMUtil was just hiding it from me since I rarely turn on `CPMUTIL_FORCE_SYSTEM`. Will be fixed in subsequent releases
