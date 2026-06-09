From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Game/solvitaire
Date: Tue, 09 Jun 2026 14:05:10 +0000
Message-ID: <523730.rc3381257959@nixpkgs.nixlore.dev>
In-Reply-To: <523730.patch.567a89e46241@nixpkgs.nixlore.dev>
References: <523730@nixpkgs.nixlore.dev> <523730.patch.567a89e46241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523730#discussion_r3381257959
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/solvitaire/package.nix b/pkgs/by-name/so/solvitaire/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "solvitaire";
> +  version = "0-unstable-2022-05-19";
> +
> +  src = fetchurl {
> +    url = "https://git.gir.st/solVItaire.git/snapshot/1883ee0c67f3e5f7807f7a886333360e31f804be.tar.gz";
> +    hash = "sha256-jxLhkb2ouVQTy7G0YXcppPOBPWbu/4uvAo+NIvkFj+o=";
> +  };

If you can it would be good for better reproducibility/readability to use fetchgit instead.

```nix
src = fetchgit {
	url = "https://git.gir.st/solVItaire.git";
	rev = "867b1e84a293b3ed1e4120d2e46f2f5e2560f57c";
	hash = "sha256-jxLhkb2ouVQTy7G0YXcppPOBPWbu/4uvAo+NIvkFj+o=";
};
```
NOTE: this example above, you might have to regenerate the hash.
