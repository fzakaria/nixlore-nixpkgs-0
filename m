From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nmgui: init at 1.0.0
Date: Sun, 24 Aug 2025 08:06:01 +0000
Message-ID: <436160.rc2296559936@nixpkgs.nixlore.dev>
In-Reply-To: <436160.patch.b65a6037444f@nixpkgs.nixlore.dev>
References: <436160@nixpkgs.nixlore.dev> <436160.patch.b65a6037444f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436160#discussion_r2296559936
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nm/nmgui/package.nix b/pkgs/by-name/nm/nmgui/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +      mkdir -p $out/bin
> +      mkdir -p $out/share/applications
> +      mkdir -p $out/opt/nmgui
> +
> +      # Copy the app files
> +      cp -r app $out/opt/nmgui/
> +
> +      cp -r ${desktopItem}/share/applications/* $out/share/applications/

https://github.com/NixOS/nixpkgs/blob/bd76323df345ec7efa40ed43ec3fb89681602d33/doc/build-helpers/trivial-build-helpers.chapter.md#usage-2-of-makedesktopitem

Use `desktopItems` and `nativeBuildInputs = [ copyDesktopItems ];`
