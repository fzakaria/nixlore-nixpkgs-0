From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wooting-bg-service: init at 0.4.8
Date: Sun, 07 Jun 2026 15:32:43 +0000
Message-ID: <529138.rc3369608304@nixpkgs.nixlore.dev>
In-Reply-To: <529138.patch.72f663e926e1@nixpkgs.nixlore.dev>
References: <529138@nixpkgs.nixlore.dev> <529138.patch.72f663e926e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529138#discussion_r3369608304
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/wootility/package.nix b/pkgs/by-name/wo/wootility/package.nix
> @@ -3,14 +3,30 @@
> [...]
> +
> +  platform = if (builtins.elemAt sys 0) == "aarch64" then "arm64" else "x64";
> +  os = if (builtins.elemAt sys 1) == "darwin" then "mac" else "linux";
> +
>    src = fetchurl {
> -    url = "https://wootility-updates.ams3.cdn.digitaloceanspaces.com/wootility-linux/Wootility-${version}.AppImage";
> -    sha256 = "sha256-KRqXjguylH5FjV6j+ckZwXbg6Wm2y0CE9HQaoNgfyc0=";
> +    url = "https://api.wooting.io/public/wootility/download?os=${os}&version=5.3.1&platform=${platform}";

Probably should use ${version}
