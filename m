From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jportaudio: init at 0-unstable-2025-10-24
Date: Thu, 25 Sep 2025 10:42:29 +0000
Message-ID: <439674.rc2378632504@nixpkgs.nixlore.dev>
In-Reply-To: <439674@nixpkgs.nixlore.dev>
References: <439674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439674#discussion_r2378632504
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/portaudio-java/package.nix b/pkgs/by-name/po/portaudio-java/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +    # Fix gradlew cannot find library issue
> +    "-DCMAKE_INSTALL_LIBDIR=lib"
> +    "-DCMAKE_BUILD_TYPE=Release"
> +  ];
> +
> +  configurePhase = ''
> +    cmake . $cmakeFlags
> +  '';

```suggestion
  configurePhase = ''
    runHook preConfigure

    cmake . $cmakeFlags

    runHook postConfigure
  '';
```
Similarly, the other overriden phases should run their respective hooks
