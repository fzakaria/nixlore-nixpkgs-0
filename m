From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update patchance 1.1.0 to 1.4.0
Date: Thu, 18 Jun 2026 23:51:34 +0000
Message-ID: <533120.rc3439523623@nixpkgs.nixlore.dev>
In-Reply-To: <533120.patch.78cde7e5e28f@nixpkgs.nixlore.dev>
References: <533120@nixpkgs.nixlore.dev> <533120.patch.78cde7e5e28f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533120#discussion_r3439523623
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jack-client/default.nix b/pkgs/development/python-modules/jack-client/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +  LIBJACK2 = "${lib.getLib libjack2}/lib/libjack${stdenv.hostPlatform.extensions.sharedLibrary}";
> +
> +  postPatch = ''
> +    if [[ ! -f "$LIBJACK2" ]]; then
> +      >&2 printf 'libjack is not found by path: %s\n' "''${LIBJACK2@Q}"
> +      exit 1
> +    fi

I don't think this line is needed. Trying to build `jack-client` means `libjack2` is built but `$LIBJACK2` was not valid path to the library. We need to fix `LIBJACK2` then.
