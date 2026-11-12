From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] burpsuite: package overhaul, modernization
Date: Thu, 12 Nov 2026 19:18:36 +0000
Message-ID: <586838.rc4555196947@nixpkgs.nixlore.dev>
In-Reply-To: <586838.patch.dffea485cb50@nixpkgs.nixlore.dev>
References: <586838@nixpkgs.nixlore.dev> <586838.patch.dffea485cb50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586838#discussion_r4555196947
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/burpsuite/package.nix b/pkgs/by-name/bu/burpsuite/package.nix
> @@ -1,96 +1,152 @@
> [...]
> +    ${lib.getBin unzip}/bin/unzip -p ${finalAttrs.src} resources/Media/icon64${iconName}.png > "$out/share/icons/hicolor/64x64/apps/burpsuite.png"
>    '';
>  
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = finalAttrs.pname;
> +      exec = finalAttrs.pname;
> +      icon = finalAttrs.pname;


The binary and icon paths don't depend on `pname` so neither should the desktop file.
```suggestion
      exec = "burpsuite";
      icon = "burpsuite";
```
