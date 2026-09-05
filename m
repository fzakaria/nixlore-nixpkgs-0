From: "wgledbetter" <wgledbetter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/i2pd: add option for tunnel type
Date: Sat, 05 Sep 2026 14:38:36 +0000
Message-ID: <560212.rc3940939777@nixpkgs.nixlore.dev>
In-Reply-To: <560212.rc3940897220@nixpkgs.nixlore.dev>
References: <560212@nixpkgs.nixlore.dev> <560212.rc3940897220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560212#discussion_r3940939777
X-GitHub-Login: wgledbetter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
> @@ -263,6 +263,14 @@ in
>            types.submodule {
>              inherit freeformType;
>              options = {
> +              type = lib.mkOption {
> +                type = types.str;

Being explicit about the allowed types would help prevent me from accidentally setting a client type in a server configuration or vice versa, but I do see that it requires maintenance overhead if new types are added upstream.
