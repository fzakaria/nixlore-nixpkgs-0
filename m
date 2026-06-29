From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-desktop: fix video playback
Date: Mon, 29 Jun 2026 20:09:11 +0000
Message-ID: <536760.rc3494426097@nixpkgs.nixlore.dev>
In-Reply-To: <536760.patch.52d502602a07@nixpkgs.nixlore.dev>
References: <536760@nixpkgs.nixlore.dev> <536760.patch.52d502602a07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536760#discussion_r3494426097
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jellyfin-desktop/package.nix b/pkgs/by-name/je/jellyfin-desktop/package.nix
> @@ -63,6 +63,9 @@ stdenv.mkDerivation (finalAttrs: {
>    qtWrapperArgs = [
>      "--set QT_STYLE_OVERRIDE Fusion"
>      "--set NIX_SSL_CERT_FILE ${cacert}/etc/ssl/certs/ca-bundle.crt"
> +    # Workaround for https://github.com/nixos/nixpkgs/issues/519073
> +    # ("jellyfin-desktop: video no longer plays")

```suggestion
    # Disable hardware acceleration to fix severe flickering in video playback
```
