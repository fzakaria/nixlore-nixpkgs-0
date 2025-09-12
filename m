From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crow-translate: 3.1.0 -> 4.0.2
Date: Fri, 12 Sep 2025 19:53:18 +0000
Message-ID: <441512.rc2345296807@nixpkgs.nixlore.dev>
In-Reply-To: <441512.patch.c158b6865ff5@nixpkgs.nixlore.dev>
References: <441512@nixpkgs.nixlore.dev> <441512.patch.c158b6865ff5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441512#discussion_r2345296807
X-GitHub-Login: eljamm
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

I think you didn't mean to include the dev desktop file, right? Also, could you please add a comment clarifying why we need to do this? that way it's less likely this will be removed by mistake.

```suggestion
  postInstall = ''
    substituteInPlace $out/share/applications/org.kde.CrowTranslate.desktop \
      --replace-fail 'Exec=crow' "Exec=$out/bin/crow"
  '';
```

**PS:** you should use `--replace-fail` instead of `--replace`, as the former is more robust in ensuring that changes are made.
