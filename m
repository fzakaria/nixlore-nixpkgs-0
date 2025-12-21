From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simplex-chat-desktop: enable on aarch64-linux
Date: Sun, 21 Dec 2025 14:48:48 +0000
Message-ID: <472745.rc2637871099@nixpkgs.nixlore.dev>
In-Reply-To: <472745.patch.9faec742ad51@nixpkgs.nixlore.dev>
References: <472745@nixpkgs.nixlore.dev> <472745.patch.9faec742ad51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472745#discussion_r2637871099
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simplex-chat-desktop/package.nix b/pkgs/by-name/si/simplex-chat-desktop/package.nix
> @@ -3,17 +3,26 @@
> [...]
> +    };
> +    "x86_64-linux" = fetchurl {
> +      url = "https://github.com/simplex-chat/simplex-chat/releases/download/v${version}/simplex-desktop-x86_64.AppImage";
> +      hash = "sha256-2XyA4UZ9EMzFnFNFFek1ka2MURBFFKyMolGMYZPD5Zw=";
> +    };
>    };
>  
> +  src = sources.${stdenv.hostPlatform.system};

```suggestion
  src = sources.${stdenv.hostPlatform.system} or throw "simplex-chat-desktop: Unsupported system";
```
