From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-kyodialog: 9.4 -> 10.1
Date: Tue, 13 Oct 2026 15:29:27 +0000
Message-ID: <526756.rc4260640172@nixpkgs.nixlore.dev>
In-Reply-To: <526756.patch.0bdf3b4dc5e5@nixpkgs.nixlore.dev>
References: <526756@nixpkgs.nixlore.dev> <526756.patch.0bdf3b4dc5e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526756#discussion_r4260640172
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-kyodialog/package.nix b/pkgs/by-name/cu/cups-kyodialog/package.nix
> @@ -98,20 +103,24 @@ stdenv.mkDerivation rec {
> [...]
> -      --replace Exec=\"/usr/bin/kyodialog${kyodialog_version}\" Exec=\"$out/bin/kyodialog\" \
> -      --replace Icon=/usr/share/kyocera/appicon_H.png Icon=$out/share/${pname}/icons/appicon_H.png
> +      --replace Exec=\"/usr/bin/kyodialog${finalAttrs.version}\" Exec=\"$out/bin/kyodialog\" \
> +      --replace Icon=/usr/share/kyocera/appicon_H.png Icon=$out/share/${finalAttrs.pname}/icons/appicon_H.png
>    '';
>  
> +  # No GitHub/GitLab/etc. release source nix-update can check, so this ships
> +  # a custom script that reads the version off the download center.

```suggestion
```
