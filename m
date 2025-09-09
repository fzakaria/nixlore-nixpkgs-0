From: "pillowtrucker" <pillowtrucker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crow-translate: 3.1.0 -> 4.0.2
Date: Tue, 09 Sep 2025 18:34:10 +0000
Message-ID: <441512.rc2334443757@nixpkgs.nixlore.dev>
In-Reply-To: <441512.rc2334433826@nixpkgs.nixlore.dev>
References: <441512@nixpkgs.nixlore.dev> <441512.rc2334433826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441512#discussion_r2334443757
X-GitHub-Login: pillowtrucker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crow-translate/package.nix b/pkgs/by-name/cr/crow-translate/package.nix
> @@ -5,65 +5,92 @@
> [...]
>      gst-plugins-base
>      gst-plugins-good
>      gst-plugins-bad
> +    gst-libav
>    ]);
> +  postInstall = ''
> +    # Install espeak-ng data files for PiperTTS
> +    if [ -d "espeak_ng-install/share/espeak-ng-data" ]; then

That is correct, but I've just realized that this is handled by an install step I added upstream and this is not required for nix any more
