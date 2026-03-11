From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rsshub: init module
Date: Wed, 11 Mar 2026 01:57:36 +0000
Message-ID: <495256.rc2915421289@nixpkgs.nixlore.dev>
In-Reply-To: <495256.rc2911970653@nixpkgs.nixlore.dev>
References: <495256@nixpkgs.nixlore.dev> <495256.rc2911970653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495256#discussion_r2915421289
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rsshub.nix b/nixos/modules/services/web-apps/rsshub.nix
> @@ -0,0 +1,142 @@
> [...]
> +
> +    port = lib.mkOption {
> +      type = lib.types.port;
> +      default = 1200;
> +      description = "Port on which RSSHub will listen.";
> +    };
> +
> +    listenAnyAddr = lib.mkEnableOption "Listen any address";

Listen address is a really bad idea, because rsshub doesn't support listen on a given address. It only can listen on any address or self-detected local addresses. This option is same to the rsshub's setting.
If seting listen address in nixos module, it is really confusing for users.
