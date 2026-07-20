From: "Tanja-4732" <Tanja-4732@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Insecure HTTP Version recommended in Nginx?
Date: Mon, 20 Jul 2026 06:33:10 +0000
Message-ID: <543719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543719
X-GitHub-Login: Tanja-4732
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The option `services.nginx.recommendedProxySettings` sets the internal/upstream HTTP Version to HTTP/1.1, which is inherently voulnerable to desync attacks, as discussed here: https://http1mustdie.com/


This is the line that's possibly at fault:  
https://github.com/NixOS/nixpkgs/blob/fd1462031fdee08f65fd0b4c6b64e22239a77870/nixos/modules/services/web-servers/nginx/default.nix#L263

Nginx has finally added support for HTTP/2 to upstream, as seen here https://github.com/nginx/nginx/pull/771, yet it's still set to 1.1 by default in this "recommendation".

See the documentation for the current options: https://nginx.org/en/docs/http/ngx_http_proxy_module.html#proxy_http_version

Can we bump this from HTTP/1.1 to HTTP/2?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/543719
