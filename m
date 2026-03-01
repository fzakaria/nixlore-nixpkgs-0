From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipse: 1.1.0 -> 1.2.1
Date: Sun, 01 Mar 2026 04:41:12 +0000
Message-ID: <484504.rc2868415285@nixpkgs.nixlore.dev>
In-Reply-To: <484504@nixpkgs.nixlore.dev>
References: <484504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484504#discussion_r2868415285
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clipse/package.nix b/pkgs/by-name/cl/clipse/package.nix
> @@ -2,26 +2,59 @@
> [...]
> +    if stdenv.hostPlatform.isDarwin then
> +      [ "darwin" ]
> +    else if enableWayland then
> +      [ "wayland" ]
> +    else if enableX11 then
> +      [ "linux" ]
> +    else
> +      [ ];

Now we could also inline this.

Also I think we should assert that enableWayland and enableX11 is not set on darwin, right?
