From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jagex-launcher: init at 0.1.8
Date: Fri, 04 Sep 2026 19:24:33 +0000
Message-ID: <547255.rc3937273762@nixpkgs.nixlore.dev>
In-Reply-To: <547255.patch.d3961a35fa90@nixpkgs.nixlore.dev>
References: <547255@nixpkgs.nixlore.dev> <547255.patch.d3961a35fa90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547255#discussion_r3937273762
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jagex-launcher/package.nix b/pkgs/by-name/ja/jagex-launcher/package.nix

```suggestion
      --replace-fail 'Exec=AppRun' 'Exec=${pname}'

    wrapProgram $out/bin/${pname} \
      --set APPIMAGE_EXTRACT_AND_RUN 1 \
      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
```
