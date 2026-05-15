From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oauth2-proxy: add trustedProxyIP option and warning when it is not set in combination with reverseProxy
Date: Fri, 15 May 2026 17:01:34 +0000
Message-ID: <518211.rc3249727583@nixpkgs.nixlore.dev>
In-Reply-To: <518211.patch.52fd7bf87ee8@nixpkgs.nixlore.dev>
References: <518211@nixpkgs.nixlore.dev> <518211.patch.52fd7bf87ee8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518211#discussion_r3249727583
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/oauth2-proxy.nix b/nixos/modules/services/security/oauth2-proxy.nix
> @@ -618,6 +629,13 @@ in
>        }
>      ];
>  
> +    warnings = lib.mkIf (cfg.reverseProxy -> cfg.trustedProxyIP == [ ]) [

This is wrong, if `reverseProxy` is `false`, the warning always triggers.
