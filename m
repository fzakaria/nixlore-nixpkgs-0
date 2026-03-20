From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luaPackages.{bcrypt,enet,etlua,luacov-reporter-lcov,nginx-lua-prometheus}: init
Date: Fri, 20 Mar 2026 02:37:23 +0000
Message-ID: <501454.rc2963673946@nixpkgs.nixlore.dev>
In-Reply-To: <501454.rc2963341262@nixpkgs.nixlore.dev>
References: <501454@nixpkgs.nixlore.dev> <501454.rc2963341262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501454#discussion_r2963673946
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
> @@ -675,6 +675,39 @@ final: prev: {
> [...]
> +        tag = "v1.3.0";
> +        hash = "sha256-CVCNeivP6tefUMseoZjiO5wMYBEPNWMy2+0KnmEIuT0=";
> +      };
> +
> +      disabled = luaOlder "5.1";
> +
> +      meta = {
> +        homepage = "https://github.com/leafo/etlua";

Also `moonscript` in the `nativeCheckInputs` has a side effect that it prevents `lua55Packages.etlua` from building. I wish that Nixpkgs can disable `doCheck` cleverly when some `nativeCheckInputs` are broken but all `nativeBuildInputs` are good...
