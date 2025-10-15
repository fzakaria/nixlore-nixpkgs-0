From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stoat-desktop: init at 1.1.12; maintainers: add v3rm1n0
Date: Wed, 15 Oct 2025 14:59:37 +0000
Message-ID: <450455.rc2432916867@nixpkgs.nixlore.dev>
In-Reply-To: <450455.patch.e228980722f1@nixpkgs.nixlore.dev>
References: <450455@nixpkgs.nixlore.dev> <450455.patch.e228980722f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450455#discussion_r2432916867
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stoat-desktop/package.nix b/pkgs/by-name/st/stoat-desktop/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +    install -m644 ${
> +      fetchurl {
> +        url = "https://raw.githubusercontent.com/stoatchat/assets/628eb2f8255c215148007f4227d2e0d5d1a67582/desktop/icon.svg";
> +        hash = "sha256-EMDwnAtfTZqhw8hMGTbMjZUrnVkP+2HkyHlSy6pZmik=";
> +      }
> +    } "$out/share/icons/hicolor/scalable/apps/stoat-desktop.svg"
> +
> +    substitute ${./stoat-desktop.desktop} "$out/share/applications/${pname}.desktop" --subst-var out

Substituting pname like this is an anti pattern.

```suggestion
    substitute ${./stoat-desktop.desktop} "$out/share/applications/stoat-desktop.desktop" --subst-var out
```
