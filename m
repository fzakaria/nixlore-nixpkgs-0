From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chroncal: init at 0.7.12
Date: Mon, 24 Aug 2026 13:43:10 +0000
Message-ID: <555349.rc3844009542@nixpkgs.nixlore.dev>
In-Reply-To: <555349.rc3836789752@nixpkgs.nixlore.dev>
References: <555349@nixpkgs.nixlore.dev> <555349.rc3836789752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555349#discussion_r3844009542
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chroncal/package.nix b/pkgs/by-name/ch/chroncal/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    repo = "chroncal";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-N3VHM5b06UNKBMGEi3txlm/XY+sq3ic+nCEAzugz+zs=";
> +  };
> +
> +  vendorHash = "sha256-kkorYX/WY/IHCAZExfkUVBxb8wl9kae8CWd+WVD9Q8k=";
> +
> +  nativeBuildInputs = [

I think the documentation could be more specific- if it's only needed during `checkPhase`, it's better to use it in only in `nativeCheckInputs`.  If the actual build needs `$HOME` as well, then it's fine the way it is.
