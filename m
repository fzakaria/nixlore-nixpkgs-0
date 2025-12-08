From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nginx: `recommendedTlsSettings` makes `nginx` failed to start when `openssl` was overriden by `libressl`
Date: Mon, 08 Dec 2025 01:51:59 +0000
Message-ID: <468731.c3624152390@nixpkgs.nixlore.dev>
In-Reply-To: <468731@nixpkgs.nixlore.dev>
References: <468731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468731#issuecomment-3624152390
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nginx calls `SSL_CONF_CTX_new` (only in openssl) for the check to see if `ssl_conf_command` (via setting `SSL_CONF_FLAG_FILE`)

https://github.com/nginx/nginx/blob/f405ef11fde6ed749318a844c010ce97483a8f98/src/event/ngx_event_openssl.c#L1881-L1894

https://github.com/nginx/nginx/blob/f405ef11fde6ed749318a844c010ce97483a8f98/src/http/modules/ngx_http_ssl_module.c#L1364-L1372

And nginx will also not support TLS v1.3 ciphers via the legacy `*ssl_ciphers` directives:
* https://github.com/nginx/nginx/issues/410#issuecomment-2562873708

AFAICT you'll have to reach out to the nginx and/or libressl upstreams for further changes, doesn't seem like there's anything we can do in nixpkgs about it if we want sensibly secure _recommendations_ (which are not enabled by default, so you can set your own directives as you see fit).

At least with libressl 4.2.0 they have [mentioned support for X25519MLKEM768](https://marc.info/?l=libressl&m=176045145321113&w=2), so there might be some other method to use that with nginx - but that API is currently undocumented and unstable.
