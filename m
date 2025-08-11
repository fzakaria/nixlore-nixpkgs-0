From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filius: init at 2.9.4
Date: Mon, 11 Aug 2025 13:38:46 +0000
Message-ID: <429463.rc2266807133@nixpkgs.nixlore.dev>
In-Reply-To: <429463.patch.7db71df6a353@nixpkgs.nixlore.dev>
References: <429463@nixpkgs.nixlore.dev> <429463.patch.7db71df6a353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429463#discussion_r2266807133
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filius/package.nix b/pkgs/by-name/fi/filius/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin $out/share/${pname}
> +    cp -r target/* $out/share/${pname}
> +
> +    # GTK_THEME is not just set to adwaita, but to the *light* adwaita because otherwise the application is sort of unusable. the terminal still has unreadable text though (light on light).
> +    # Without _JAVA_AWT_WM_NONREPARENTING, if you launch filius, it's just a white window, i.e. broken.

```suggestion
    # `GTK_THEME` is not just set to adwaita, but to the *light*
    # adwaita, because otherwise the application is sort of unusable.
    # The terminal still has unreadable text though (light on light).
    # Without `_JAVA_AWT_WM_NONREPARENTING`, if you launch filius,
    # it's just a white window, i.e. broken.
```

Cleanup
