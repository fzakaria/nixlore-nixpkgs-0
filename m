From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anarch-re: init at z2
Date: Mon, 28 Jul 2025 20:50:46 +0000
Message-ID: <429114.rc2237840472@nixpkgs.nixlore.dev>
In-Reply-To: <429114.rc2237473083@nixpkgs.nixlore.dev>
References: <429114@nixpkgs.nixlore.dev> <429114.rc2237473083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429114#discussion_r2237840472
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anarch-re/package.nix b/pkgs/by-name/an/anarch-re/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    repo = "anarch-re";
> +    rev = finalAttrs.version;
> +    hash = "sha256-k8zCLhcynVStaql4eGl0HFrLwF0WWfz4Prxn3x5Exxk=";
> +  };
> +
> +  strictDeps = true;
> +
> +  nativeBuildInputs = [

It's important for cross compilation, you can look at [BUILD.md](https://git.sr.ht/~marcin-serwin/anarch-re/tree/main/item/BUILD.md) for more info. If you want to test it yourself you can try building it with
```
nix build github:dvn0/nixpkgs/dvn0/anarch-re-init#pkgsCross.aarch64-multiplatform.anarch-re
```
but it will take a while because cross compiled derivations are not cached.
