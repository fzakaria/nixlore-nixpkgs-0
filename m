From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reqable: add wrapGAppsHook3 to fix GSettings runtime error
Date: Mon, 09 Feb 2026 03:49:24 +0000
Message-ID: <484793.rc2780455948@nixpkgs.nixlore.dev>
In-Reply-To: <484793.rc2750494006@nixpkgs.nixlore.dev>
References: <484793@nixpkgs.nixlore.dev> <484793.rc2750494006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484793#discussion_r2780455948
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reqable/package.nix b/pkgs/by-name/re/reqable/package.nix
> @@ -76,7 +78,6 @@ stdenv.mkDerivation (finalAttrs: {
>      mkdir $out/bin
>      makeWrapper $out/share/reqable/reqable $out/bin/reqable \
>        --prefix LD_LIBRARY_PATH : $out/share/reqable/lib \

```suggestion
   makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
   makeWrapper $out/share/reqable/reqable $out/bin/reqable \
     --prefix LD_LIBRARY_PATH : $out/share/reqable/lib
```

and mark `dontWrapGApps = true;`, fyi https://nixos.org/manual/nixpkgs/unstable/#ssec-gnome-common-issues-double-wrapped and https://nixos.org/manual/nixpkgs/unstable/#ssec-gnome-common-issues-double-wrapped
