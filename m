From: "pillowtrucker" <pillowtrucker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crow-translate: 3.1.0 -> 4.0.2
Date: Fri, 12 Sep 2025 19:57:43 +0000
Message-ID: <441512.rc2345313236@nixpkgs.nixlore.dev>
In-Reply-To: <441512.rc2345296807@nixpkgs.nixlore.dev>
References: <441512@nixpkgs.nixlore.dev> <441512.rc2345296807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441512#discussion_r2345313236
X-GitHub-Login: pillowtrucker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crow-translate/package.nix b/pkgs/by-name/cr/crow-translate/package.nix
> @@ -5,59 +5,64 @@
> [...]
> +    (lib.cmakeBool "WITH_PIPER_TTS" withPiper)
> +  ];
> +  postInstall = ''
> +    grep -v "X-KDE-Shortcuts" $out/share/applications/org.kde.CrowTranslate.desktop > $out/share/applications/org.kde.CrowTranslate-Dev.desktop
> +    substituteInPlace $out/share/applications/org.kde.CrowTranslate-Dev.desktop \
> +      --replace 'Exec=crow' "Exec=/home/wrath/crow-flake/crow-translate/build-debug/crow"
> +    substituteInPlace $out/share/applications/org.kde.CrowTranslate.desktop \
> +      --replace 'Exec=crow' "Exec=$out/bin/crow"

sorry about that and thank you!
