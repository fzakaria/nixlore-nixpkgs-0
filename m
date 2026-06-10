From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] xtb: init at 6.7.1
Date: Wed, 10 Jun 2026 22:10:10 +0000
Message-ID: <530405.rc3391846464@nixpkgs.nixlore.dev>
In-Reply-To: <530405.patch.0856fdbe3135@nixpkgs.nixlore.dev>
References: <530405@nixpkgs.nixlore.dev> <530405.patch.0856fdbe3135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530405#discussion_r3391846464
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/numsa/package.nix b/pkgs/by-name/nu/numsa/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +  patches = [
> +    # Use nixpkgs' mstore instead of building it from source
> +    ./use-external-mstore.patch
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace config/install-mod.py \
> +      --replace-fail "/usr/bin/env python" "${lib.getExe python3}"

Is this used at build-time or runtime?
