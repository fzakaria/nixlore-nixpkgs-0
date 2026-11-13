From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] morphe-desktop: init at 2.5.0
Date: Fri, 13 Nov 2026 17:12:40 +0000
Message-ID: <587727.rc4566352619@nixpkgs.nixlore.dev>
In-Reply-To: <587727.patch.251990c6c066@nixpkgs.nixlore.dev>
References: <587727@nixpkgs.nixlore.dev> <587727.patch.251990c6c066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587727#discussion_r4566352619
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/morphe-desktop/package.nix b/pkgs/by-name/mo/morphe-desktop/package.nix

```suggestion

  preFixup = ''
    makeWrapper ${lib.getExe jre} "$out/bin/morphe-desktop" \
    --add-flags "-jar $out/share/morphe-desktop/morphe-desktop.jar" \
    --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libGL ]} \
    --set _JAVA_AWT_WM_NONREPARENTING 1 \
    "''${gappsWrapperArgs[@]}"
  '';
```
The usual pattern is to call `makeWrapper` in `preFixup`.
