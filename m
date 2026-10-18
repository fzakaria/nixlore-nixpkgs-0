From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] okular: add mobile version
Date: Sun, 18 Oct 2026 10:32:22 +0000
Message-ID: <575303.rc4306681794@nixpkgs.nixlore.dev>
In-Reply-To: <575303.rc4306655446@nixpkgs.nixlore.dev>
References: <575303@nixpkgs.nixlore.dev> <575303.rc4306655446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575303#discussion_r4306681794
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/gear/okular/default.nix b/pkgs/kde/gear/okular/default.nix
> @@ -30,7 +40,20 @@ mkKdeDerivation {
>      djvulibre
>      ebook_tools
>      discount
> +
> +    # Needed at runtime by the mobile UI
> +    kirigami-addons

Yes, it's ~12mb:
```
nix path-info -s /nix/store/c3jiq7kjj23x9z0v7wphmzpq036gfl2j-kirigami-addons-1.15.0
/nix/store/c3jiq7kjj23x9z0v7wphmzpq036gfl2j-kirigami-addons-1.15.0         11416072
```

Can be fixed with:

```
  dontWrapQtApps = true;
  postFixup = ''
    wrapQtApp $out/bin/okular
    wrapQtApp $mobile/bin/okularkirigami \
      --prefix NIXPKGS_QT6_QML_IMPORT_PATH : ${kirigami-addons}/$qtQmlPrefix \
      --prefix XDG_DATA_DIRS : ${kirigami-addons}/share
  '';
```

Should I? :)
