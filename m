From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beyond-all-reason: add desktop item
Date: Thu, 02 Oct 2025 23:17:39 +0000
Message-ID: <448043.rc2400374478@nixpkgs.nixlore.dev>
In-Reply-To: <448043.patch.f26d273cc204@nixpkgs.nixlore.dev>
References: <448043@nixpkgs.nixlore.dev> <448043.patch.f26d273cc204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448043#discussion_r2400374478
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beyond-all-reason/package.nix b/pkgs/by-name/be/beyond-all-reason/package.nix
> @@ -12,12 +12,24 @@ let
> [...]
> +    ls -lisah ${appimageContents}
> +    install -m 444 -D ${appimageContents}/beyond-all-reason.desktop $out/share/applications/beyond-all-reason.desktop
> +    install -m 444 -D ${appimageContents}/beyond-all-reason.png \
> +      $out/share/icons/hicolor/0x0/apps/beyond-all-reason.png
> +    substituteInPlace $out/share/applications/beyond-all-reason.desktop \
> +      --replace-fail 'Exec=AppRun' 'Exec=beyond-all-reason'
> +    substituteInPlace $out/share/applications/beyond-all-reason.desktop \
> +      --replace-fail 'Icon=beyond-all-reason' "Icon=$out/share/icons/hicolor/0x0/apps/beyond-all-reason.png"

Shouldn't be necessary if the icon is located correctly.

```suggestion
```
