From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netpeek: init at 0.2.3.1
Date: Sun, 03 Aug 2025 12:50:39 +0000
Message-ID: <430214.rc2249962758@nixpkgs.nixlore.dev>
In-Reply-To: <430214.patch.7cae352fd664@nixpkgs.nixlore.dev>
References: <430214@nixpkgs.nixlore.dev> <430214.patch.7cae352fd664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430214#discussion_r2249962758
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netpeek/package.nix b/pkgs/by-name/ne/netpeek/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    libadwaita
> +    libportal-gtk4
> +  ];
> +
> +  dependencies = with python3Packages; [
> +    pygobject3
> +  ];
> +

```suggestion

    dontWrapGApps = true;

    preFixup = ''
      makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
    '';

```
