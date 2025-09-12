From: "pillowtrucker" <pillowtrucker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crow-translate: 3.1.0 -> 4.0.2
Date: Fri, 12 Sep 2025 17:10:46 +0000
Message-ID: <441512.rc2344954712@nixpkgs.nixlore.dev>
In-Reply-To: <441512.rc2344441401@nixpkgs.nixlore.dev>
References: <441512@nixpkgs.nixlore.dev> <441512.rc2344441401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441512#discussion_r2344954712
X-GitHub-Login: pillowtrucker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crow-translate/package.nix b/pkgs/by-name/cr/crow-translate/package.nix
> @@ -5,65 +5,86 @@
> [...]
> +  postInstall = ''
> +    substituteInPlace $out/share/applications/org.kde.CrowTranslate.desktop \
> +      --replace 'Exec=crow' "Exec=$out/bin/crow"
> +  '';
>  
>    preFixup = ''
>      qtWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0")
>    '';

This was necessary in qt5, I kind of cargo-culted it into the qt6 release because I wasn't sure, but it's definitely not needed if I remove gstreamer as a backend
