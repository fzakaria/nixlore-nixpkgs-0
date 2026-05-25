From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] revive: 1.11.0 -> 1.15.0
Date: Mon, 25 May 2026 13:27:14 +0000
Message-ID: <510296.rc3298404297@nixpkgs.nixlore.dev>
In-Reply-To: <510296.patch.f983beed685b@nixpkgs.nixlore.dev>
References: <510296@nixpkgs.nixlore.dev> <510296.patch.f983beed685b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510296#discussion_r3298404297
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/revive/package.nix b/pkgs/by-name/re/revive/package.nix
> @@ -1,58 +1,73 @@
> [...]
> -      git -C $out rev-parse HEAD > $out/COMMIT
> -      rm -rf $out/.git
> -    '';
> +    hash =
> +      if stdenv.hostPlatform.isDarwin then
> +        "sha256-SfMI9qLk/L4Zh5kgqEO0QoqonBQTl5JCuickpe1Q3lU=" # For some reason there is a hash mismatch on darwin.
> +      else
> +        "sha256-38NFrKNkVp3hvv5/4bT2JR6mi5Pb7Atx/1xbx5HmOX4=";

In ./testdata/package_directory_mismatch/api/ is a v1 and V1 directory. I would recommend to rm one or both in postFetch.

Found with
```
find . -not -path '*/.*' | tr '[:upper:]' '[:lower:]' | sort | uniq -d
```
