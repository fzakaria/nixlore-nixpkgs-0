From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crow-translate: 3.1.0 -> 4.0.2
Date: Fri, 12 Sep 2025 19:44:37 +0000
Message-ID: <441512.rc2345267291@nixpkgs.nixlore.dev>
In-Reply-To: <441512.rc2344162180@nixpkgs.nixlore.dev>
References: <441512@nixpkgs.nixlore.dev> <441512.rc2344162180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441512#discussion_r2345267291
X-GitHub-Login: eljamm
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

I set up a KDE Plasma VM to test this and I can reproduce the issue. What's interesting is that OCR still seems to be working, despite the permissions error:

[Screencast From 2025-09-12 20-42-46.webm](https://github.com/user-attachments/assets/1a2d4308-6aca-4ba5-90cc-e8d483a8444e)

But the message can get quite annoying, so I guess we can modify the desktop file, at least as a temporary measure.
