From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authentik: add updateScript
Date: Mon, 08 Jun 2026 08:23:00 +0000
Message-ID: <492436.rc3371715434@nixpkgs.nixlore.dev>
In-Reply-To: <492436.rc3371408116@nixpkgs.nixlore.dev>
References: <492436@nixpkgs.nixlore.dev> <492436.rc3371408116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492436#discussion_r3371715434
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authentik/proxy.nix b/pkgs/by-name/au/authentik/proxy.nix
> @@ -2,13 +2,13 @@
> [...]
> +  proxy,
>  }:
>  
>  buildGoModule {
>    pname = "authentik-proxy-outpost";
>    inherit (authentik) version src;
> -  inherit vendorHash;
> +  inherit (proxy) vendorHash;

It's not. `proxy` comes from the the `scope` and refers to the proxy component and not the proxy outpost.

In `2026.5` the `proxy` component has been renamed to `server` (the `authentik-server` binary), which would avoid the name confusion.
