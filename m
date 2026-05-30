From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 8.2-unstable-2026-10-29
Date: Sat, 30 May 2026 20:54:07 +0000
Message-ID: <461881.rc3329308451@nixpkgs.nixlore.dev>
In-Reply-To: <461881.rc3328990707@nixpkgs.nixlore.dev>
References: <461881@nixpkgs.nixlore.dev> <461881.rc3328990707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461881#discussion_r3329308451
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polymc/package.nix b/pkgs/by-name/po/polymc/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +  inherit (polymc) version meta;
> +
> +  paths = [ polymc ];
> +  nativeBuildInputs = [ kdePackages.wrapQtAppsHook ];
> +  buildInputs = with kdePackages; [
> +    qtbase
> +    qtwayland
> +  ];

Re-checked after the latest force-push (`8a961fd`): the `mkIf` → `if/then/else` and `INSTALL_BUNDLE` → `CMakeLists.txt` fixes both landed, and `polymc-unwrapped` now evals clean on all four systems. 🎉

This is the last remaining darwin blocker though — the wrapper still has `qtwayland` ungated (`polymc:71-73`), so `polymc` throws on darwin (CI will still report 0 darwin rebuilds because of it):

```
Refusing to evaluate package 'qtwayland-6.11.0' … not available on the requested hostPlatform: aarch64-darwin
```

Same gating as the unwrapped pkg is needed here:

```suggestion
  buildInputs = [
    kdePackages.qtbase
  ]
  ++ lib.optional stdenv.hostPlatform.isLinux kdePackages.qtwayland;
```
