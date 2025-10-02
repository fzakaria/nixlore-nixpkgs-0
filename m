From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.imageio: fetch patch to fix failing tests
Date: Thu, 02 Oct 2025 12:27:11 +0000
Message-ID: <447685.rc2398635893@nixpkgs.nixlore.dev>
In-Reply-To: <447685.patch.f00040367dd7@nixpkgs.nixlore.dev>
References: <447685@nixpkgs.nixlore.dev> <447685.patch.f00040367dd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447685#discussion_r2398635893
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imageio/default.nix b/pkgs/development/python-modules/imageio/default.nix
> @@ -52,6 +54,19 @@ buildPythonPackage rec {
> [...]
>    };
>  
> +  patches = [
> +    (fetchpatch2 {
> +      # https://github.com/imageio/imageio/issues/1139
> +      # https://github.com/imageio/imageio/pull/1144
> +      name = "fix-pyav-13-1-compat";
> +      url = "https://github.com/imageio/imageio/commit/eadfc5906f5c2c3731f56a582536dbc763c3a7a9.patch";

```suggestion
      url = "https://github.com/imageio/imageio/commit/eadfc5906f5c2c3731f56a582536dbc763c3a7a9.patch?full_index=1";
```
or use `fetchpatch`
