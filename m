From: "felissedano" <felissedano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetuml: init at 3.9
Date: Sun, 21 Sep 2025 22:53:25 +0000
Message-ID: <445085.rc2366428566@nixpkgs.nixlore.dev>
In-Reply-To: <445085.rc2366422239@nixpkgs.nixlore.dev>
References: <445085@nixpkgs.nixlore.dev> <445085.rc2366422239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445085#discussion_r2366428566
X-GitHub-Login: felissedano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jetuml/package.nix b/pkgs/by-name/je/jetuml/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    exec = "jetuml";
> +    comment = meta.description;
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/bin $out/share/java $out/share/icons
> +
> +    cp -r ${desktopItem}/share/applications $out/share/

So I should delete the `cp -r ${desktopItem}/share/applications $out/share/` line and put `copyDesktopItems` in nativeBuildInputs?
