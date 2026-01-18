From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] charles: fix desktop icons and mime integration
Date: Sun, 18 Jan 2026 08:20:52 +0000
Message-ID: <481233.rc2702215927@nixpkgs.nixlore.dev>
In-Reply-To: <481233.patch.3a6f91205bee@nixpkgs.nixlore.dev>
References: <481233@nixpkgs.nixlore.dev> <481233.patch.3a6f91205bee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481233#discussion_r2702215927
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/charles/default.nix b/pkgs/applications/networking/charles/default.nix
> @@ -21,6 +21,7 @@ let
>        ...
>      }@attrs:
>      let
> +      iconName = "charles-proxy" + lib.optionalString (lib.versionAtLeast version "5.0") "5";

nit: even though iconName is used on line 81/83 it's always set to `charles-proxy` due to that being version <= 4 so this var is probably un-necessary, you just need it on line 35.
