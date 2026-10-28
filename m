From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xdg-desktop-portal-hyprland: 1.4.1 -> 1.5.0
Date: Wed, 28 Oct 2026 17:41:49 +0000
Message-ID: <580005.rc4404038890@nixpkgs.nixlore.dev>
In-Reply-To: <580005.patch.1b4b92c3af3e@nixpkgs.nixlore.dev>
References: <580005@nixpkgs.nixlore.dev> <580005.patch.1b4b92c3af3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580005#discussion_r4404038890
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xd/xdg-desktop-portal-hyprland/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-hyprland/package.nix
> @@ -70,23 +72,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      --prefix PATH ":" ${lib.makeBinPath [ slurp ]}
>  
>      wrapProgramShell $out/libexec/xdg-desktop-portal-hyprland \
>        --prefix PATH ":" ${
>          lib.makeBinPath [
>            (placeholder "out")
>            grim
> +          hyprland

We should definitely remove this from path. Since we removed the override https://github.com/NixOS/nixpkgs/pull/580006/changes#diff-2a0030aad6c6a750df9d7404cc5f71bd41e6a3ff0183e5b80c5b79254637e0aaL48
