From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] applesauce: init at 0.5.19
Date: Sun, 07 Sep 2025 18:58:56 +0000
Message-ID: <441001.rc2328805104@nixpkgs.nixlore.dev>
In-Reply-To: <441001.patch.829cc555dcfb@nixpkgs.nixlore.dev>
References: <441001@nixpkgs.nixlore.dev> <441001.patch.829cc555dcfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441001#discussion_r2328805104
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/applesauce/package.nix b/pkgs/by-name/ap/applesauce/package.nix
> @@ -0,0 +1,36 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  rustPlatform,
> +}:
> +
> +rustPlatform.buildRustPackage rec {

```suggestion
rustPlatform.buildRustPackage (finalAttrs: {
```
a bit more convenient than `rec` (you can see exactly which comes from where + you can reuse implicit attrs, such as `finalAttrs.finalPackage`)
