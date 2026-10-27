From: "mserajnik" <mserajnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drop maintainership of tuxedo-rs and tailor-gui
Date: Tue, 27 Oct 2026 11:00:49 +0000
Message-ID: <579555.rc4387849279@nixpkgs.nixlore.dev>
In-Reply-To: <579555.patch.705e61d83ad5@nixpkgs.nixlore.dev>
References: <579555@nixpkgs.nixlore.dev> <579555.patch.705e61d83ad5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579555#discussion_r4387849279
X-GitHub-Login: mserajnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tailor-gui/package.nix b/pkgs/by-name/ta/tailor-gui/package.nix
> @@ -65,9 +65,7 @@ stdenv.mkDerivation {
>      '';
>      homepage = "https://github.com/AaronErhardt/tuxedo-rs";
>      license = lib.licenses.gpl2Plus;
> -    maintainers = with lib.maintainers; [
> -      xaverdh
> -    ];
> +    maintainers = with lib.maintainers; [ ];

The treefmt check fails because the `tailor-gui` maintainer list is now empty, which leaves the `with lib.maintainers;` in front of it unused. Dropping it fixes the lint:

```suggestion
    maintainers = [ ];
```
