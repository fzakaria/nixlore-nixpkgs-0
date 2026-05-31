From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bacnet-stack: 1.3.5 -> 1.5.0
Date: Sun, 31 May 2026 19:46:57 +0000
Message-ID: <516996.rc3330835784@nixpkgs.nixlore.dev>
In-Reply-To: <516996.patch.4ee4fa98d522@nixpkgs.nixlore.dev>
References: <516996@nixpkgs.nixlore.dev> <516996.patch.4ee4fa98d522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516996#discussion_r3330835784
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bacnet-stack/package.nix b/pkgs/by-name/ba/bacnet-stack/package.nix
> @@ -2,34 +2,42 @@
> [...]
>  
> -  buildPhase = ''
> -    make BUILD=debug BACNET_PORT=linux BACDL_DEFINE=-DBACDL_BIP=1 BACNET_DEFINES=" -DPRINT_ENABLED=1 -DBACFILE -DBACAPP_ALL -DBACNET_PROPERTY_LISTS"
> -  '';
> +  cmakeFlags = [
> +    (lib.cmakeBool "BACDL_BIP" true)
> +    (lib.cmakeBool "BACNET_STACK_BUILD_APPS" true)
> +  ];

Are those really necessary anymore? They are already the default in upstreams `CMakeLists.txt`.
