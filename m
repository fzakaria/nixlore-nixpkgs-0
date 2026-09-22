From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sing-box: support immutable /etc
Date: Tue, 22 Sep 2026 03:03:43 +0000
Message-ID: <540786.rc4068136111@nixpkgs.nixlore.dev>
In-Reply-To: <540786.patch.e2d5ca966a89@nixpkgs.nixlore.dev>
References: <540786@nixpkgs.nixlore.dev> <540786.patch.e2d5ca966a89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540786#discussion_r4068136111
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sing-box.nix b/nixos/modules/services/networking/sing-box.nix
> @@ -50,7 +51,7 @@ in
>        serviceConfig = {
>          User = "sing-box";
>          Group = "sing-box";
> -        ConfigurationDirectory = "sing-box";
> +        ConfigurationDirectory = lib.mkIf (!immutableEtc) "sing-box";

So with immutable /etc, the directory can't be created?
