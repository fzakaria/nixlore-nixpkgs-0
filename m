From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntfy: add nginx support
Date: Tue, 31 Mar 2026 12:19:41 +0000
Message-ID: <490234.rc3015528824@nixpkgs.nixlore.dev>
In-Reply-To: <490234.rc2881361450@nixpkgs.nixlore.dev>
References: <490234@nixpkgs.nixlore.dev> <490234.rc2881361450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490234#discussion_r3015528824
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ntfy-sh.nix b/nixos/modules/services/misc/ntfy-sh.nix
> @@ -135,5 +150,28 @@ in
> [...]
> +          locations."/" = {
> +            proxyPass = "http://${cfg.settings.listen-http or defaultListen}";
> +            proxyWebsockets = true;
> +            recommendedProxySettings = false;
> +            extraConfig = ''
> +              proxy_set_header Host $host;
> +              proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
> +

I dropped the `recommendedProxySettings = false` line, so these should be picked up again now.

In my testing, the generated nginx.conf only adds these new headers (compared to previous) but is otherwise unchanged:
```
    proxy_set_header        X-Real-IP $remote_addr;
    proxy_set_header        X-Forwarded-Proto $scheme;
    proxy_set_header        X-Forwarded-Host $host;
    proxy_set_header        X-Forwarded-Server $hostname;
```
