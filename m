From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update patchance 1.1.0 to 1.4.0
Date: Fri, 19 Jun 2026 00:14:06 +0000
Message-ID: <533120.rc3439587714@nixpkgs.nixlore.dev>
In-Reply-To: <533120.rc3439523623@nixpkgs.nixlore.dev>
References: <533120@nixpkgs.nixlore.dev> <533120.rc3439523623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533120#discussion_r3439587714
X-GitHub-Login: unclechu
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

I don’t think it would be the right move here. It’s totally technically possible there is a typo in `LIBJACK2 = "${lib.getLib libjack2}/lib/libjack${stdenv.hostPlatform.extensions.sharedLibrary}";` value. Which would mean the package will build successfully while in runtime the path would lead to nowhere.
