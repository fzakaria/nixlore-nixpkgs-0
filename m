From: "ashleyghooper" <ashleyghooper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ete: init at 0-unstable-2025-08-17
Date: Fri, 10 Oct 2025 08:23:16 +0000
Message-ID: <448949.rc2418897866@nixpkgs.nixlore.dev>
In-Reply-To: <448949.patch.32277fd18674@nixpkgs.nixlore.dev>
References: <448949@nixpkgs.nixlore.dev> <448949.patch.32277fd18674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448949#discussion_r2418897866
X-GitHub-Login: ashleyghooper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/et/ete-unwrapped/package.nix b/pkgs/by-name/et/ete-unwrapped/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +    (lib.cmakeBool "BUILD_CLIENT" true)
> +    (lib.cmakeBool "BUILD_ETMAIN_MOD" true)
> +    (lib.cmakeFeature "CMAKE_INSTALL_PREFIX" "${placeholder "out"}/lib/ete")
> +  ];
> +
> +  postInstall = ''
> +    mkdir -p $out/bin
> +    for f in ete-ded.${arch} ete.${arch}; do

Hi @drupol , building for 32-bit, looks a mismatch on the `arch` between `x86` and `i386`. Hopefully this log explains:

```
       > Install the project...
       > -- Install configuration: "Release"
       > -- Installing: /nix/store/gk641p167xwd2kbp75yc8g60pcjf5ngg-ete-0-unstable-2025-08-17/lib/ete/ete-ded.x86
       > -- Installing: /nix/store/gk641p167xwd2kbp75yc8g60pcjf5ngg-ete-0-unstable-2025-08-17/lib/ete/ete.x86
       > -- Installing: /nix/store/gk641p167xwd2kbp75yc8g60pcjf5ngg-ete-0-unstable-2025-08-17/lib/ete/etmain/cgame.mp.i386.so
       > -- Installing: /nix/store/gk641p167xwd2kbp75yc8g60pcjf5ngg-ete-0-unstable-2025-08-17/lib/ete/etmain/qagame.mp.i386.so
       > -- Installing: /nix/store/gk641p167xwd2kbp75yc8g60pcjf5ngg-ete-0-unstable-2025-08-17/lib/ete/etmain/ui.mp.i386.so
       > mv: cannot stat '/nix/store/gk641p167xwd2kbp75yc8g60pcjf5ngg-ete-0-unstable-2025-08-17/lib/ete/ete-ded.i386': No such file or directory
```
