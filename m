From: "pillowtrucker" <pillowtrucker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crow-translate: 3.1.0 -> 4.0.2
Date: Fri, 12 Sep 2025 19:49:15 +0000
Message-ID: <441512.rc2345280979@nixpkgs.nixlore.dev>
In-Reply-To: <441512.rc2344162180@nixpkgs.nixlore.dev>
References: <441512@nixpkgs.nixlore.dev> <441512.rc2344162180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441512#discussion_r2345280979
X-GitHub-Login: pillowtrucker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crow-translate/package.nix b/pkgs/by-name/cr/crow-translate/package.nix
> @@ -5,65 +5,86 @@
> [...]
>      gst-plugins-good
>      gst-plugins-bad
> +    gst-libav
>    ]);
> +  postInstall = ''
> +    substituteInPlace $out/share/applications/org.kde.CrowTranslate.desktop \
> +      --replace 'Exec=crow' "Exec=$out/bin/crow"
> +  '';

It works through the fallback mechanism via the interactive endpoint, but this way we don't get any information about the screen it was actually taken on so we can't adjust dpi calculations, so it's highly discouraged. I wish there was a better way to do this, but this is "simple" on any other distribution where all the desktop files are in one location and writable. I don't think it's a high priority for the kwin guys to add another mechanism for authorization.
