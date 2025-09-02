From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kclvm: fix build
Date: Tue, 02 Sep 2025 21:12:15 +0000
Message-ID: <439686.rc2317185803@nixpkgs.nixlore.dev>
In-Reply-To: <439686.patch.853401413bc3@nixpkgs.nixlore.dev>
References: <439686@nixpkgs.nixlore.dev> <439686.patch.853401413bc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439686#discussion_r2317185803
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kc/kclvm/package.nix b/pkgs/by-name/kc/kclvm/package.nix
> @@ -7,20 +7,32 @@
> [...]
> -    rev = "v${version}";
> -    hash = "sha256-6XDLxTpgENhP7F51kicAJB7BNMtX4cONKJApAhqgdno=";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-AGogBdAj1T2Sh09PYPZ92IYVs+TnoCg9TPfZa6rJHig=";
> +    postFetch = ''
> +      cd $out
> +      patch -p1 < ${./fix-build.patch}
> +    '';

Does `cargoPatches` work instead?
