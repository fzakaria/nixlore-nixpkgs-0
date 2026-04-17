From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.21
Date: Fri, 17 Apr 2026 17:48:12 +0000
Message-ID: <510466.rc3102223537@nixpkgs.nixlore.dev>
In-Reply-To: <510466.patch.48c4d2d4efc3@nixpkgs.nixlore.dev>
References: <510466@nixpkgs.nixlore.dev> <510466.patch.48c4d2d4efc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510466#discussion_r3102223537
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
> @@ -0,0 +1,248 @@
> [...]
> +      write-darwin-bundle "$out" "T3 Code (Alpha)" t3code-desktop t3code
> +    ''
> +    + ''
> +      mkdir --parents \
> +        "$out"/share/icons/hicolor/1024x1024/apps \
> +        "$out"/share/icons/hicolor/scalable/apps
> +      install --mode=444 ${desktopIcon} \
> +        "$out"/share/icons/hicolor/1024x1024/apps/t3code.png

Funny thing, `1024x1024` is not in the spec (max is `512x512`), so most DEs don't implement it. But if you move it to `$out/share/icons`, it works fine

```suggestion
      mkdir --parents "$out"/share/icons/hicolor/scalable/apps
      install --mode=444 ${desktopIcon} \
        "$out"/share/icons/t3code.png
```
