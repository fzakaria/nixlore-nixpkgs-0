From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangowc: fix build when `enableXwayland = false`
Date: Tue, 18 Nov 2025 16:41:14 +0000
Message-ID: <462834.rc2538922564@nixpkgs.nixlore.dev>
In-Reply-To: <462834.patch.0aeb8cbc9807@nixpkgs.nixlore.dev>
References: <462834@nixpkgs.nixlore.dev> <462834.patch.0aeb8cbc9807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462834#discussion_r2538922564
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mangowc/package.nix b/pkgs/by-name/ma/mangowc/package.nix
> @@ -57,6 +57,10 @@ stdenv.mkDerivation (finalAttrs: {
>      xwayland
>    ];
>  
> +  mesonFlags = [
> +    "-Dxwayland=${if enableXWayland then "enabled" else "disabled"}"

```suggestion
    (lib.mesonEnable "xwayland" enableXWayland)
```
