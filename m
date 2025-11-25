From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] quictls: remove; nginx/angie: remove quic flavors; haproxy: migrate to openssl
Date: Tue, 25 Nov 2025 11:53:18 +0000
Message-ID: <464333.rc2559713532@nixpkgs.nixlore.dev>
In-Reply-To: <464333.rc2558833114@nixpkgs.nixlore.dev>
References: <464333@nixpkgs.nixlore.dev> <464333.rc2558833114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464333#discussion_r2559713532
X-GitHub-Login: mweinelt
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

Yeah, it apparently does. The `ecdh` part was confusing to me, and it seemed like setting groups manually was the way forward.

Now, I think the benefit is that groups can be looked up very easily and I'm not sure where I would have looked up P-256/384.

```
> openssl list -tls1_3 -tls-groups
secp256r1:secp384r1:secp521r1:x25519:x448:brainpoolP256r1tls13:brainpoolP384r1tls13:brainpoolP512r1tls13:ffdhe2048:ffdhe3072:ffdhe4096:ffdhe6144:ffdhe8192:MLKEM512:MLKEM768:MLKEM1024:SecP256r1MLKEM768:X25519MLKEM768:SecP384r1MLKEM1024
❯ openssl list -tls1_2 -tls-groups
sect163k1:sect163r1:sect163r2:sect193r1:sect193r2:sect233k1:sect233r1:sect239k1:sect283k1:sect283r1:sect409k1:sect409r1:sect571k1:sect571r1:secp160k1:secp160r1:secp160r2:secp192k1:secp192r1:secp224k1:secp224r1:secp256k1:secp256r1:secp384r1:secp521r1:brainpoolP256r1:brainpoolP384r1:brainpoolP512r1:x25519:x448
