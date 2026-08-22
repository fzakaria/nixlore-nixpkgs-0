From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] umbriel, xdg-desktop-portal-umbriel, nixos/umbriel: init
Date: Sat, 22 Aug 2026 01:54:33 +0000
Message-ID: <555208.rc3834779354@nixpkgs.nixlore.dev>
In-Reply-To: <555208.rc3834597412@nixpkgs.nixlore.dev>
References: <555208@nixpkgs.nixlore.dev> <555208.rc3834597412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555208#discussion_r3834779354
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xd/xdg-desktop-portal-umbriel/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-umbriel/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    sdbus-cpp_2
> +    systemd
> +    pipewire
> +    libdrm
> +    libgbm
> +    cairo
> +    tomlplusplus
> +    nlohmann_json

Removing this makes the build fail because that header file looks for other headers from the same library that don't exist otherwise. Will make a bug report upstream though since this does look unintended.
