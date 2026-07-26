From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellium-desktop: init at 0-unstable-2026-07-23
Date: Sun, 26 Jul 2026 22:50:43 +0000
Message-ID: <546102.rc3653618405@nixpkgs.nixlore.dev>
In-Reply-To: <546102.patch.f363f38c1fca@nixpkgs.nixlore.dev>
References: <546102@nixpkgs.nixlore.dev> <546102.patch.f363f38c1fca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546102#discussion_r3653618405
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jellium-desktop/package.nix b/pkgs/by-name/je/jellium-desktop/package.nix
> @@ -0,0 +1,208 @@
> [...]
> +    install -Dm644 resources/linux/net.nullsum.JelliumDesktop.svg \
> +                    "$out/share/icons/hicolor/scalable/apps/net.nullsum.JelliumDesktop.svg"
> +
> +    makeWrapper                                 \
> +      "$appDir/jellium-desktop"                 \
> +      "$out/bin/jellium-desktop"                \
> +      --set CEF_PATH "${cef}"                   \
> +      --prefix LD_LIBRARY_PATH : "$appDir:${cef}"

```suggestion
    makeWrapper "$appDir/jellium-desktop" "$out/bin/jellium-desktop" \
      --set CEF_PATH "${cef}" \
      --prefix LD_LIBRARY_PATH : "$appDir:${cef}"
```
