From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uzdoom: init at 4.14.3
Date: Sun, 30 Nov 2025 01:52:53 +0000
Message-ID: <466404.rc2573293480@nixpkgs.nixlore.dev>
In-Reply-To: <466404.patch.109b32fd3757@nixpkgs.nixlore.dev>
References: <466404@nixpkgs.nixlore.dev> <466404.patch.109b32fd3757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466404#discussion_r2573293480
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uz/uzdoom/package.nix b/pkgs/by-name/uz/uzdoom/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +    (lib.cmakeBool "DYN_OPENAL" false)
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +    (lib.cmakeBool "HAVE_VULKAN" true)
> +    (lib.cmakeBool "HAVE_GLES2" false)
> +  ];
> +
> +  installPhase = lib.optionalString stdenv.hostPlatform.isDarwin ''

`runHook`
