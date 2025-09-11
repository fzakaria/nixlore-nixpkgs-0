From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unordered_dense: init at 4.5.0; shader-slang: unvendor unordered_dense
Date: Thu, 11 Sep 2025 10:44:13 +0000
Message-ID: <441856.rc2340101710@nixpkgs.nixlore.dev>
In-Reply-To: <441856.patch.3cf56fb1651e@nixpkgs.nixlore.dev>
References: <441856@nixpkgs.nixlore.dev> <441856.patch.3cf56fb1651e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441856#discussion_r2340101710
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unordered_dense/package.nix b/pkgs/by-name/un/unordered_dense/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    repo = "unordered_dense";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-TfbW+Pu8jKS+2oKldA6sE4Xzt0R+VBPitGv89OWxUjs=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    ninja

This is a header-only library, so I don't think we need to pull in ninja?

Edit: never mind, upstream also uses meson and ninja, so let's keep it
