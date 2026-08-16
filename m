From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] spice-gtk: 0.42 -> 0.43; split into spice-glib and spice-gtk
Date: Sun, 16 Aug 2026 14:50:21 +0000
Message-ID: <550821.rc3792017906@nixpkgs.nixlore.dev>
In-Reply-To: <550821.patch.01d482b74fd3@nixpkgs.nixlore.dev>
References: <550821@nixpkgs.nixlore.dev> <550821.patch.01d482b74fd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550821#discussion_r3792017906
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spice-gtk/package.nix b/pkgs/by-name/sp/spice-gtk/package.nix
> @@ -64,44 +67,52 @@
> [...]
> +    repo = "spice-gtk";
> +    tag = "v0.43";
> +    hash = "sha256-e0B3shnXDwKMPvy1nyz/iNPPRGJbnygh0bqIufq/93g=";
> +    fetchSubmodules = true;
>    };
> +  # Required since we strip .git
> +  postUnpack = ''
> +    echo "0.43" > source/.tarball-version

```suggestion
    echo "${version}" > source/.tarball-version
```
