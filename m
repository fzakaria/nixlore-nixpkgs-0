From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-script-exporter: switch to maintained fork
Date: Mon, 08 Sep 2025 19:46:40 +0000
Message-ID: <435767.rc2331206597@nixpkgs.nixlore.dev>
In-Reply-To: <435767.patch.4a80d0038783@nixpkgs.nixlore.dev>
References: <435767@nixpkgs.nixlore.dev> <435767.patch.4a80d0038783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435767#discussion_r2331206597
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/script-exporter.nix b/pkgs/servers/monitoring/prometheus/script-exporter.nix
> @@ -4,26 +4,36 @@
> [...]
>  }:
> -
>  buildGoModule rec {
> +  subPackages = [ "cmd" ];
> +  postInstall = ''
> +    mv $out/bin/cmd $out/bin/script_exporter
> +  '';
> +

It would be nice to preserve some more standard ordering where pname and version at the top, then src and then the rest in roughly they order they are being required.
