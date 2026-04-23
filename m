From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bilibili-video-downloader: init at 0.2.1
Date: Thu, 23 Apr 2026 23:29:24 +0000
Message-ID: <508525.rc3134533588@nixpkgs.nixlore.dev>
In-Reply-To: <508525@nixpkgs.nixlore.dev>
References: <508525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508525#discussion_r3134533588
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bilibili-video-downloader/package.nix b/pkgs/by-name/bi/bilibili-video-downloader/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +  postInstall = ''
> +    install -Dm644 src-tauri/icons/128x128.png $out/share/icons/hicolor/128x128/apps/${finalAttrs.pname}.png
> +    mkdir -p $out/share/applications
> +    cat > $out/share/applications/${finalAttrs.pname}.desktop <<EOF
> +    [Desktop Entry]
> +    Name=Bilibili Video Downloader
> +    Exec=${finalAttrs.pname}
> +    Icon=${finalAttrs.pname}

```suggestion
    cat > $out/share/applications/bilibili-video-downloader.desktop <<EOF
    [Desktop Entry]
    Name=Bilibili Video Downloader
    Exec=bilibili-video-downloader
    Icon=bilibili-video-downloader
```
We have a helper for that, makeDesktopItem.
