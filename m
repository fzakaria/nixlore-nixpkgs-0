From: "andrew-isakov" <andrew-isakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] citrix_workspace: 25.05 -> 25.08.10
Date: Sun, 30 Nov 2025 14:03:22 +0000
Message-ID: <464965.rc2573674812@nixpkgs.nixlore.dev>
In-Reply-To: <464965.rc2572960044@nixpkgs.nixlore.dev>
References: <464965@nixpkgs.nixlore.dev> <464965.rc2572960044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464965#discussion_r2573674812
X-GitHub-Login: andrew-isakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/citrix-workspace/generic.nix b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
> @@ -306,19 +331,26 @@ stdenv.mkDerivation rec {
> [...]
>        patchelf --replace-needed libjpeg.so.8 libjpeg.so $fname
>      done
> +
> +    # 25.08.0+ bundles webkit2gtk 4.0
> +    find $out/opt/citrix-icaclient/usr/lib -name "libwebkit2gtk-4.0.so.*" | while read -r fname; do
> +      # lib needs libjpeg.so.8, but nixpkgs provides libjpeg.so.9
> +      patchelf --replace-needed libjpeg.so.8 libjpeg.so $fname
> +    done

:(
https://github.com/user-attachments/assets/ae2fbccb-d1b2-4db9-add8-14f74a609bea
