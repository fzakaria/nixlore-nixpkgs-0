From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obj2voxel: init at 1.3.4
Date: Wed, 20 Dec 2023 06:07:20 +0000
Message-ID: <254299.rc1432285280@nixpkgs.nixlore.dev>
In-Reply-To: <254299.rc1429172810@nixpkgs.nixlore.dev>
References: <254299@nixpkgs.nixlore.dev> <254299.rc1429172810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254299#discussion_r1432285280
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/obj2voxel/package.nix b/pkgs/by-name/ob/obj2voxel/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "obj2voxel";
> +  version = "1.3.4";
> +
> +  src = (
> +    fetchFromGitHub {
> +      owner = "Eisenwave";
> +      repo = finalAttrs.pname;

Doesn't sound unreasonable, but wouldn't it be more appropriate to apply this change using a treewide commit supplemented by some contributor documentation to be read by all contributors?

I'm asking because using `pname` to construct repo URLs seems to be very common even among new packages, as verified by doing
```
grep -r 'repo = .*pname' pkgs/by-name
```
(`pkgs/by-name` being a fairly new mechanism)
