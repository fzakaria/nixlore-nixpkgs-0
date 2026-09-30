From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanagawa-gtk-theme: reinit at 0-unstable-2023-07-03
Date: Wed, 30 Sep 2026 12:19:38 +0000
Message-ID: <568459.rc4144475878@nixpkgs.nixlore.dev>
In-Reply-To: <568459.patch.efc6558f66d0@nixpkgs.nixlore.dev>
References: <568459@nixpkgs.nixlore.dev> <568459.patch.efc6558f66d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568459#discussion_r4144475878
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kanagawa-gtk-theme/package.nix b/pkgs/by-name/ka/kanagawa-gtk-theme/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "GTK theme with the Kanagawa colour palette";
> +    homepage = "https://github.com/Fausto-Korpsvart/Kanagawa-GKT-Theme";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ iynaix ];
> +    platforms = gtk3.meta.platforms;

This is a bit silly, let `gtk3` itself be why it doesn't build on certain platforms. And even then I'm skeptical it actually needs to be brought in as an explicit dependency?


```suggestion
    platforms = lib.platforms.all;
```
