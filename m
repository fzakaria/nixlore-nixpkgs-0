From: "avlnoir" <avlnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rakazo: init at 0.16.0
Date: Wed, 25 Nov 2026 10:34:02 +0000
Message-ID: <592919.rc4693610101@nixpkgs.nixlore.dev>
In-Reply-To: <592919.patch.5b5f007e5665@nixpkgs.nixlore.dev>
References: <592919@nixpkgs.nixlore.dev> <592919.patch.5b5f007e5665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592919#discussion_r4693610101
X-GitHub-Login: avlnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rakazo/package.nix b/pkgs/by-name/ra/rakazo/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    hash = "sha256-RSdlRhKUXeJw3MdwwqwTCSqJQ2k8u2jHiid/4LYCLnQ=";
> +  };
> +
> +  contents = appimageTools.extract { inherit pname version src; };
> +in
> +appimageTools.wrapType2 {
> +  inherit pname version src;
> +

Maybe disable the built-in updater using the upstream-supported "RAKAZO_DISABLE_AUTO_UPDATE=1" environment variable in "profile". For updates should be managed by Nix rather than relying on the immutability of the Nix store to prevent self-updates.
