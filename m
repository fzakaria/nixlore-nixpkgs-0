From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] http-nu: init at 0.5.0
Date: Sat, 22 Nov 2025 03:12:29 +0000
Message-ID: <458947.rc2551876769@nixpkgs.nixlore.dev>
In-Reply-To: <458947.patch.182ca73786c0@nixpkgs.nixlore.dev>
References: <458947@nixpkgs.nixlore.dev> <458947.patch.182ca73786c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458947#discussion_r2551876769
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/http-nu/package.nix b/pkgs/by-name/ht/http-nu/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  nativeBuildInputs = lib.optionals stdenvNoCC.hostPlatform.isDarwin [
> +    libclang
> +  ];
> +
> +  env = lib.optionalAttrs stdenvNoCC.hostPlatform.isDarwin {
> +    LIBCLANG_PATH = "${lib.getLib libclang}/lib";
> +  };

Try `nativeBuildInputs = lib.optionals stdenvNoCC.hostPlatform.isDarwin [ rustPlatform.bindgenHook ];`
