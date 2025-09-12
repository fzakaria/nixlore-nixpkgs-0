From: "pillowtrucker" <pillowtrucker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crow-translate: 3.1.0 -> 4.0.2
Date: Fri, 12 Sep 2025 17:05:51 +0000
Message-ID: <441512.rc2344941276@nixpkgs.nixlore.dev>
In-Reply-To: <441512.rc2344162180@nixpkgs.nixlore.dev>
References: <441512@nixpkgs.nixlore.dev> <441512.rc2344162180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441512#discussion_r2344941276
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

this part is definitely required for the kwin dbus authorization. It's kind of stupid but it checks the path of the running process against what is in the desktop file and it doesn't accept relative paths
