From: "railwhale" <railwhale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] portmaster: init at 2.2.1; nixos/portmaster: init
Date: Fri, 31 Jul 2026 22:06:43 +0000
Message-ID: <442904.rc3693636486@nixpkgs.nixlore.dev>
In-Reply-To: <442904.patch.1191021a7a48@nixpkgs.nixlore.dev>
References: <442904@nixpkgs.nixlore.dev> <442904.patch.1191021a7a48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442904#discussion_r3693636486
X-GitHub-Login: railwhale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/portmaster/package.nix b/pkgs/by-name/po/portmaster/package.nix
> @@ -0,0 +1,285 @@
> [...]
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = "portmaster";
> +      desktopName = "Portmaster";
> +      genericName = "Application Firewall";
> +      exec = "portmaster";
> +      icon = "portmaster";
> +      comment = finalAttrs.meta.description;

A small nitpick, I'm not a reviewer or anything.
I believe it's best practice to *not* depend on meta-attributes in the package itself.
```nix
comment = "Free and open-source application firewall";
```
