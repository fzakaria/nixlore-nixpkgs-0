From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform: refactor, move to pkgs/by-name
Date: Wed, 02 Sep 2026 09:58:28 +0000
Message-ID: <557625.rc3912915724@nixpkgs.nixlore.dev>
In-Reply-To: <557625.rc3912885255@nixpkgs.nixlore.dev>
References: <557625@nixpkgs.nixlore.dev> <557625.rc3912885255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557625#discussion_r3912915724
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terraform/package.nix b/pkgs/by-name/te/terraform/package.nix
> @@ -13,93 +13,102 @@
> [...]
> -      ...
> -    }@attrs:
> -    let
> -      attrs' = removeAttrs attrs [
> -        "version"
> -        "hash"
> -        "vendorHash"
> +  package = buildGoModule rec {

```
buildGoModule (finalAttrs: {
  pname = "terraform";
  version = "1.16.0";
  ...
  passthru = {
    inherit plugins;
    withPlugins = select: withPlugins finalAttrs.finalPackage (select plugins);
    full = finalAttrs.passthru.withPlugins (p: lib.filter lib.isDerivation (lib.attrValues p.actualProviders));
    tests.plugins = runCommand "terraform-plugin-test" {
      nativeBuildInputs = [ (finalAttrs.passthru.withPlugins (p: [ p.hashicorp_random ])) ];
    } ''...'';
  };
})
```
