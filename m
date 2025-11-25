From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] quictls: remove; nginx/angie: remove quic flavors; haproxy: migrate to openssl
Date: Tue, 25 Nov 2025 07:32:12 +0000
Message-ID: <464333.rc2558833114@nixpkgs.nixlore.dev>
In-Reply-To: <464333.patch.788e084c8525@nixpkgs.nixlore.dev>
References: <464333@nixpkgs.nixlore.dev> <464333.patch.788e084c8525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464333#discussion_r2558833114
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -205,9 +205,9 @@ let
>              ${optionalString (cfg.sslDhparam != null) "ssl_dhparam ${cfg.sslDhparam};"}
>  
>              ${optionalString cfg.recommendedTlsSettings ''
> -              # Keep in sync with https://ssl-config.mozilla.org/#server=nginx&config=intermediate
> +              # Consider https://ssl-config.mozilla.org/#server=nginx&config=intermediate as the lower bound
>  
> -              ssl_ecdh_curve X25519:prime256v1:secp384r1;
> +              ssl_conf_command Groups "X25519MLKEM768:X25519:P-256:P-384";

Why didn't you keep ssl_ecdh_curve here? It also works with X25519MLKEM768 if I remember correctly.
