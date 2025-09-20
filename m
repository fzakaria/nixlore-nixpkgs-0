From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] helium: init at 0.4.6.1
Date: Sat, 20 Sep 2025 10:30:30 +0000
Message-ID: <444577.rc2365577408@nixpkgs.nixlore.dev>
In-Reply-To: <444577.patch.2f837020e92a@nixpkgs.nixlore.dev>
References: <444577@nixpkgs.nixlore.dev> <444577.patch.2f837020e92a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444577#discussion_r2365577408
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helium/package.nix b/pkgs/by-name/he/helium/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +      aarch64-darwin = fetchurl {
> +        name = "helium_0.4.6.1_arm64-macos.dmg";
> +        url = "https://github.com/imputnet/helium-macos/releases/download/0.4.6.1/helium_${finalAttrs.version}_arm64-macos.dmg";
> +        hash = "sha256-K9fnxc5sDAiDj008IzwLI4BBI5mrfz3FpuECF2s+5pw=";
> +      };
> +      x86_64-darwin = fetchurl {
> +        name = "helium_0.4.6.1_x86_64-macos.dmg";
> +        url = "https://github.com/imputnet/helium-macos/releases/download/0.4.6.1/helium_${finalAttrs.version}_x86_64-macos.dmg";

```suggestion
  src =
    let
      inherit (finalAttrs) version;
    in
    {
      aarch64-darwin = fetchurl {
        name = "helium_${version}_arm64-macos.dmg";
        url = "https://github.com/imputnet/helium-macos/releases/download/${version}/helium_${version}_arm64-macos.dmg";
        hash = "sha256-K9fnxc5sDAiDj008IzwLI4BBI5mrfz3FpuECF2s+5pw=";
      };
      x86_64-darwin = fetchurl {
        name = "helium_${version}_x86_64-macos.dmg";
        url = "https://github.com/imputnet/helium-macos/releases/download/${version}/helium_${version}_x86_64-macos.dmg";
```
this way you, the maintainer, will have easier time to update -- it's just a matter of changing `version` and hashes

`inherit (finalAttrs) version;` is here just for the sake of saving horizontal space, cuz a string with two `finalAttrs.version` in it is a bit too long
