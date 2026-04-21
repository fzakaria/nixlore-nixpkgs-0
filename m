From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntfy: add nginx support
Date: Tue, 21 Apr 2026 20:35:42 +0000
Message-ID: <490234.rc3120166386@nixpkgs.nixlore.dev>
In-Reply-To: <490234.patch.0011ddd37d69@nixpkgs.nixlore.dev>
References: <490234@nixpkgs.nixlore.dev> <490234.patch.0011ddd37d69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490234#discussion_r3120166386
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ntfy-sh.nix b/nixos/modules/services/misc/ntfy-sh.nix
> @@ -135,5 +150,23 @@ in
> [...]
> +
> +      services.nginx = lib.mkIf cfg.nginx.enable {
> +        enable = true;
> +        virtualHosts."${cfg.nginx.virtualHost}" = {
> +          addSSL = true;
> +
> +          locations."/" = {
> +            proxyPass = "http://${cfg.settings.listen-http or defaultListen}";

this might break if someone sets only a port like `:8000`, so i would suggest just having a port option in the nginx config above and hardcode th IP to either `127.0.0.1` or `[::1]` depending (ideally the latter because ipv6). that would also prevent ppl from accidentally binding to all interfaces and bypassing the reverse proxy that way


```suggestion
            proxyPass = "http://[::1]:${cfg.nginx.port}";
```
