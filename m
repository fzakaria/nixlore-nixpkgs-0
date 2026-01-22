From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] various: move qt6 applications to by-name (easy cases)
Date: Thu, 22 Jan 2026 22:59:31 +0000
Message-ID: <476463.rc2718940151@nixpkgs.nixlore.dev>
In-Reply-To: <476463.patch.17fe487f5a91@nixpkgs.nixlore.dev>
References: <476463@nixpkgs.nixlore.dev> <476463.patch.17fe487f5a91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476463#discussion_r2718940151
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/input-leap/package.nix b/pkgs/by-name/in/input-leap/package.nix
> @@ -21,20 +21,20 @@
>    openssl,
>    pkgsStatic,
>    pkg-config,
> -  qtbase,
> -  qttools,
> +  qt6,
>    wrapGAppsHook3,

To not break the overriding interface, what about using this?

```suggestion
  wrapGAppsHook3,
  avahi' ? avahi.override { withLibdnssdCompat = true; },
```
