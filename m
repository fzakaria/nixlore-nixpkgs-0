From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/firefox: make variant librewolf
Date: Tue, 09 Dec 2025 00:00:14 +0000
Message-ID: <467398.rc2600562732@nixpkgs.nixlore.dev>
In-Reply-To: <467398.patch.9085e0f99a45@nixpkgs.nixlore.dev>
References: <467398@nixpkgs.nixlore.dev> <467398.patch.9085e0f99a45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467398#discussion_r2600562732
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/firefox/librewolf.nix b/nixos/modules/programs/firefox/librewolf.nix
> @@ -0,0 +1,21 @@
> [...]
> +  firefoxLib = import ./lib.nix;
> +in
> +{
> +  imports = [
> +    (firefoxLib.mkFirefoxBaseModule {
> +      variant = "librewolf";
> +      prettyName = "Librewolf";
> +      defaultPackage = pkgs.librewolf;

```suggestion
      defaultPackage = pkgs.librewolf;
      relatedPackages = [
        "librewolf"
        "librewolf-bin"
      ];
```
