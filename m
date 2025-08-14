From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libvfn: init at 5.1.0
Date: Thu, 14 Aug 2025 12:22:52 +0000
Message-ID: <433639.rc2276480218@nixpkgs.nixlore.dev>
In-Reply-To: <433639.patch.44d00e69a952@nixpkgs.nixlore.dev>
References: <433639@nixpkgs.nixlore.dev> <433639.patch.44d00e69a952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433639#discussion_r2276480218
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libvfn/package.nix b/pkgs/by-name/li/libvfn/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "libvfn";
> +  version = "5.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "SamsungDS";
> +    repo = "libvfn";
> +    rev = "v${version}";

If it's a tagged release, use `tag` — `rev` should only point to commit SHAs

```suggestion
    tag = "v${finalAttrs.version}";
```
