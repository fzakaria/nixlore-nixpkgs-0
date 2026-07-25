From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpu-screen-recorder: 5.13.9 -> 6.0.1
Date: Sat, 25 Jul 2026 22:19:46 +0000
Message-ID: <543541.rc3651161206@nixpkgs.nixlore.dev>
In-Reply-To: <543541.patch.dc52dcfe2adf@nixpkgs.nixlore.dev>
References: <543541@nixpkgs.nixlore.dev> <543541.patch.dc52dcfe2adf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543541#discussion_r3651161206
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpu-screen-recorder/package.nix b/pkgs/by-name/gp/gpu-screen-recorder/package.nix
> @@ -22,20 +22,26 @@
> [...]
>      url = "https://repo.dec05eba.com/gpu-screen-recorder";
>      tag = finalAttrs.version;
> -    hash = "sha256-rGjS21eY2XfcdRwmKE2hJO1+FIXAmmBJ4y2oKgSwoRM=";
> +    hash = "sha256-nYkol0bidSwjSJIsBYsT0BE8ouMmOActWQZQCOsJvw8=";
>    };
>  
> +  postPatch = ''
> +    substituteInPlace src/capture/v4l2.c \

It's now dlopen-ed in more than one place: https://git.dec05eba.com/gpu-screen-recorder/commit/?h=5.15.1&id=ca164636cca3777f12428042d73a40aae2a26f73
